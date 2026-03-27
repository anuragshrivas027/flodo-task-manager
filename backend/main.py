from fastapi.middleware.cors import CORSMiddleware
from fastapi import FastAPI
from database import engine, SessionLocal
import models
from schemas import TaskCreate
import time

# Create database tables
models.Base.metadata.create_all(bind=engine)

app = FastAPI()

# Root API
@app.get("/")
def read_root():
    return {"message": "API is running successfully"}

# Create Task
@app.post("/tasks")
def create_task(task: TaskCreate):
    time.sleep(2)  # 2-second delay

    db = SessionLocal()

    new_task = models.Task(
        title=task.title,
        description=task.description,
        due_date=task.due_date,
        status=task.status,
        blocked_by=task.blocked_by
    )

    db.add(new_task)
    db.commit()
    db.refresh(new_task)

    return {"message": "Task created", "task": new_task}

# Get All Tasks
@app.get("/tasks")
def get_tasks():
    db = SessionLocal()
    tasks = db.query(models.Task).all()
    return tasks

# Get Single Task
@app.get("/tasks/{task_id}")
def get_task(task_id: int):
    db = SessionLocal()
    task = db.query(models.Task).filter(models.Task.id == task_id).first()

    if not task:
        return {"error": "Task not found"}

    return task

# Update Task
@app.put("/tasks/{task_id}")
def update_task(task_id: int, task: TaskCreate):
    time.sleep(2)  # 2-second delay

    db = SessionLocal()
    existing = db.query(models.Task).filter(models.Task.id == task_id).first()

    if not existing:
        return {"error": "Task not found"}

    existing.title = task.title
    existing.description = task.description
    existing.due_date = task.due_date
    existing.status = task.status
    existing.blocked_by = task.blocked_by

    db.commit()
    db.refresh(existing)

    return {"message": "Task updated", "task": existing}

# Delete Task
@app.delete("/tasks/{task_id}")
def delete_task(task_id: int):
    db = SessionLocal()
    task = db.query(models.Task).filter(models.Task.id == task_id).first()

    if not task:
        return {"error": "Task not found"}

    db.delete(task)
    db.commit()

    return {"message": "Task deleted"}

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)