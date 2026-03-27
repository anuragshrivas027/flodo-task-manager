# Task Management App (Flutter + FastAPI)

## Overview

This project is a full-stack Task Management application built using Flutter for the frontend and FastAPI for the backend. The application allows users to create, manage, update, and delete tasks with a clean and responsive UI.

This project was developed as part of the Flodo AI take-home assignment.

---

## Demo Video

https://drive.google.com/file/d/1MRtdBpHvo5bOes4G8qwX8QY7710nyqSH/view?usp=sharing

---

## Developer Information

Name: Anurag Shrivas  
Location: Gwalior, Madhya Pradesh, India  
Email: anuragshrivas357@gmail.com  
GitHub: https://github.com/anuragshrivas027  

---

## Tech Stack

Frontend:
- Flutter
- Dart

Backend:
- FastAPI (Python)

Database:
- SQLite

Tools:
- VS Code
- Git
- Uvicorn
- Postman / Swagger

---

## Features Implemented

### Core Features

1. Create Task  
Users can create a new task with:
- Title
- Description
- Due Date
- Status (To-Do, In Progress, Done)
- Blocked By (optional dependency)

2. Read Tasks  
All tasks are displayed in a list view with proper UI cards.

3. Update Task  
Users can edit existing tasks with pre-filled data.

4. Delete Task  
Users can delete any task using the delete button.

---

### Advanced Features

1. Draft Feature  
- While typing a task, data is saved automatically  
- If the user exits and comes back, data is restored  

2. Search Functionality  
- Search tasks by title in real-time  

3. Filter Functionality  
- Filter tasks by status:
  - All
  - To-Do
  - In Progress
  - Done  

4. Blocked Task Logic  
- Tasks that depend on another task are greyed out  
- If the parent task is not "Done", the dependent task is disabled  

5. Loading State + Delay  
- 2-second delay added on create/update  
- Button disabled during operation  
- Loading indicator shown  
- Prevents multiple submissions  

6. Clean UI  
- Responsive layout  
- Status badges  
- Professional card design  

---

## Project Structure

FlodoAssignment/
│
├── backend/
│   ├── main.py
│   ├── models.py
│   ├── schemas.py
│   ├── database.py
│
├── frontend/
│   └── task_app/
│       ├── lib/
│       │   ├── screens/
│       │   ├── widgets/
│       │   ├── services/
│       │   └── models/
│
├── Screenshots of Project/
├── README.md

---

## Installation and Setup

### Step 1: Install Required Software

Install the following:

1. Python (3.8 or above)
2. Flutter SDK
3. VS Code
4. Git

---

### Step 2: Backend Setup

Navigate to backend folder:

cd backend

Create virtual environment:

python -m venv venv

Activate environment:

Windows:
venv\Scripts\activate

Install dependencies:

pip install fastapi uvicorn sqlalchemy

Run backend server:

python -m uvicorn main:app --reload

Backend will run at:

http://127.0.0.1:8000

Swagger API docs:

http://127.0.0.1:8000/docs

---

### Step 3: Frontend Setup

Navigate to frontend:

cd frontend/task_app

Install dependencies:

flutter pub get

Run application:

flutter run

Select Chrome or Windows when prompted.

---

## API Endpoints

GET /tasks  
Fetch all tasks  

POST /tasks  
Create new task  

PUT /tasks/{id}  
Update task  

DELETE /tasks/{id}  
Delete task  

---

## How to Use the Application

1. Click the "+" button to add a new task  
2. Fill all required fields  
3. Optionally select a blocking task  
4. Save task  
5. Use edit button to update  
6. Use delete button to remove  
7. Use search bar to filter tasks  
8. Use filter chips to filter by status  

---

## Assignment Track

Track A: Full-Stack Builder  

- Flutter frontend  
- FastAPI backend  
- SQLite database  
- REST API integration  

---

## AI Usage

AI tools like ChatGPT were used to:
- Structure project architecture  
- Debug issues  
- Improve UI design  
- Implement features like draft, filters, and delay  

All code was understood, tested, and modified as required.

---

## Notes

- Application follows all core assignment requirements  
- Focus was on clean UI, proper state management, and full functionality  
- Extra effort was given to UX improvements like loading state and draft feature  

---

## Screenshots

The following screenshots demonstrate the application UI and features:

- Main Task List Screen
- Add Task Screen
- Edit Task Screen
- Filter and Search Functionality
- Blocked Task UI
- Loading State

Screenshots are available in the "Screenshots of Project" folder.

---

## Conclusion

This project demonstrates:
- Full-stack development skills  
- API integration  
- UI/UX design  
- State management  
- Problem-solving ability  

The application is complete, functional, and ready for production-level improvements.