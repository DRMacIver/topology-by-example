"""How a process forked by a test ends."""

import os
from typing import NoReturn


def exit_child(fd: int, payload: bytes, status: int = 0) -> NoReturn:
    """Write ``payload`` to the pipe ``fd`` and end this forked process, whatever happens.

    The parent may have closed the other end, so that the write fails. The process ends all the
    same: an exception that left it would go on into pytest, which would run the rest of the
    session a second time in the child."""
    try:
        view = memoryview(payload)
        while view:
            view = view[os.write(fd, view):]
    finally:
        os._exit(status)
