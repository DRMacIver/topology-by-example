"""How a process forked by a test ends, a pool of such processes, and a test module that
runs in one."""

import contextlib
import functools
import gc
import json
import os
import select
import traceback
from collections.abc import Callable, Mapping, Sequence
from pathlib import Path
from typing import Any, NoReturn

import pytest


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
                gc.disable()  # (a collection would touch, and so copy, all that is shared)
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


def share_module_tests(namespace: dict[str, Any], tests: Mapping[str, Callable[[Path], object]],
                       warm: Callable[[], object], at_least: int = 6) -> None:
    """Have the tests named in ``tests`` run in up to four forked processes when a run without
    pytest-xdist has selected ``at_least`` of them; each reports what its own process found.

    ``tests[name]`` runs the test in a directory of its own, making its fixtures itself, and
    ``warm()`` makes before the fork what they all read. Called at the end of a test module with
    its ``globals()``."""
    found: dict[str, str] = {}  # test: its traceback, or "" if it passed

    def reporting(name, test):
        @functools.wraps(test)
        def report(*args, **kwargs):
            if name not in found:
                return test(*args, **kwargs)
            if found[name]:
                raise AssertionError(found[name])
        return report

    for name in tests:
        namespace[name] = reporting(name, namespace[name])

    @pytest.fixture(scope="module", autouse=True)
    def _shared_module_tests(request, tmp_path_factory):
        path = Path(namespace["__file__"])
        names = [item.originalname for item in request.session.items
                 if item.path == path and item.originalname in tests]
        n_workers = min(4, os.process_cpu_count() or 1)
        if (len(names) >= at_least and n_workers >= 2 and hasattr(os, "fork")
                and not os.environ.get("PYTEST_XDIST_WORKER")):
            warm()
            base = tmp_path_factory.mktemp(path.stem)

            def run(name):
                (base / name).mkdir()
                tests[name](base / name)

            results = run_pool([functools.partial(run, name) for name in names], n_workers)
            found.update((name, error) for name, (error, _) in zip(names, results, strict=True))
        yield
        found.clear()

    namespace["_shared_module_tests"] = _shared_module_tests
