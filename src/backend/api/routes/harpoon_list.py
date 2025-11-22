from fastapi import APIRouter
from pydantic import BaseModel

from ...services.baml_client import b

router = APIRouter(prefix="/api/v1/harpoon_list")

class AgentRequest(BaseModel):
    prompt: str

# class AgentResponse(BaseModel):
#     content: str
#     tool_name: str

@router.post("/")
def process(request: AgentRequest):
    response = b.AgentChat(request.prompt)
    return response
