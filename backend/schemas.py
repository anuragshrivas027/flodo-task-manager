from pydantic import BaseModel
from typing import Optional

class TaskCreate(BaseModel):
    title: str
    description: str
    due_date: str
    status: str
    blocked_by: Optional[int] = None