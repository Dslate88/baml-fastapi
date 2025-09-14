from fastapi import APIRouter
from pydantic import BaseModel

from ...services.baml_client import b

router = APIRouter(prefix="/api/v1/chat")

class AgentRequest(BaseModel):
    prompt: str

class AgentResponse(BaseModel):
    content: str = Field(..., description="Main AI response text")
    tool_name: str = Field(..., description="Name of the responding tool")
    extra: Optional[Dict[str, Any]] = Field(
        default_factory=dict,
        description="Any additional fields returned by the agent"
    )

@router.post("/")
def process(request: AgentRequest):
    resp = b.AgentChat(request.prompt)

    return resp
