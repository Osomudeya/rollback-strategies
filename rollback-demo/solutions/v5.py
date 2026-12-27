import json
import os
import socket

import redis
from flask import Flask, redirect, render_template, request

app = Flask(__name__)
db = redis.Redis(host=os.getenv("REDIS_HOST", "redis"), decode_responses=True)

VERSION = "v5"
COLOR = "#1e7a45"
BUTTON = "Complete"


def read_task(raw):
    if raw.startswith("{"):
        task = json.loads(raw)
        title = task.get("title") or task.get("name")
        return {"title": title, "done": task["done"]}
    title, status = raw.split("|")
    return {"title": title, "done": status == "done"}


def write_task(task):
    return json.dumps(task)


def page(**values):
    return render_template(
        "page.html", version=VERSION, color=COLOR, button=BUTTON,
        pod=socket.gethostname(), **values)


def show_tasks(message=None):
    tasks = [read_task(raw) for raw in db.lrange("tasks", 0, -1)]
    return page(tasks=tasks, message=message)


@app.get("/")
def home():
    return show_tasks()


@app.post("/add")
def add():
    task = {"title": request.form["title"], "done": False}
    db.rpush("tasks", write_task(task))
    return redirect("/")


@app.post("/complete/<int:task_id>")
def complete(task_id):
    task = read_task(db.lindex("tasks", task_id))
    task["done"] = True
    db.lset("tasks", task_id, write_task(task))
    return show_tasks(message=os.environ["SUCCESS_MESSAGE"])


@app.get("/health")
def health():
    return "ok"


@app.errorhandler(500)
def server_error(error):
    return page(error=True), 500
