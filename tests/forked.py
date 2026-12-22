"""How a process forked by a test ends, and a pool of such processes."""

import contextlib
import json
import os
import select
import traceback
from collections.abc import Callable, Sequence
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


def run_pool(tasks: Sequence[Callable[[], object]], n_workers: int,
             around: Callable[[], contextlib.AbstractContextManager] = contextlib.nullcontext,
             ) -> list[tuple[str, int]]:
    """Run ``tasks`` in ``n_workers`` forked processes, each taking the next task when it has
    done one, inside ``around()``. For each task: its traceback ("" if it passed), and the
    number it returned (0 if it returned none). A task whose process ended before it answered,
    or that no process was left to run, has failed."""
    workers = []  # (process, pipe of the numbers of its tasks, pipe of its answers)
    for _ in range(min(n_workers, len(tasks))):
        task_r, task_w = os.pipe()
        answer_r, answer_w = os.pipe()
        pid = os.fork()
        if pid == 0:
            try:
                os.close(task_w)
                os.close(answer_r)
                for _, other_w, other_r in workers:  # (or these would not see the parent close them)
                    os.close(other_w)
                    os.close(other_r.fileno())
                with around(), os.fdopen(task_r, "rb") as asked:
                    for line in asked:
                        error, count = "", 0
                        try:
                            result = tasks[int(line)]()
                            count = result if isinstance(result, int) else 0
                        except BaseException:
                            error = traceback.format_exc()
                        view = memoryview(json.dumps([error, count]).encode() + b"\n")
                        while view:
                            view = view[os.write(answer_w, view):]
            finally:
                exit_child(answer_w, b"")
        os.close(task_r)
        os.close(answer_w)
        workers.append((pid, task_w, os.fdopen(answer_r, "rb")))

    results = [("no forked worker was left to run this", 0)] * len(tasks)
    waiting = iter(range(len(tasks)))
    busy = {}  # the pipe of a worker's answers: the pipe of its tasks, and the task it has

    def give(task_w, answers) -> None:
        task = next(waiting, None)
        if task is not None:
            results[task] = ("the forked worker ended before it answered", 0)
            busy[answers] = task_w, task
            with contextlib.suppress(BrokenPipeError):  # (it has ended: its answer is empty)
                os.write(task_w, b"%d\n" % task)

    try:
        for _, task_w, answers in workers:
            give(task_w, answers)
        while busy:
            for answers in select.select(list(busy), [], [])[0]:
                task_w, task = busy.pop(answers)
                line = answers.readline()
                if line.endswith(b"\n"):
                    error, count = json.loads(line)
                    results[task] = error, count
                    give(task_w, answers)
    finally:
        for _, task_w, answers in workers:
            os.close(task_w)
            answers.close()
        for pid, _, _ in workers:
            os.waitpid(pid, 0)
    return results
