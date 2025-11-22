from fastapi import APIRouter
from .chat import router as chat_router
from .harpoon_list import router as harpoon_list_router

router = APIRouter()
router.include_router(chat_router)
router.include_router(harpoon_list_router)
