"""How a process forked by a test ends, a pool of such processes, and a test module that
runs in one."""

import contextlib
import functools
import gc
import json
import os
import select
import traceback
import types
from collections.abc import Callable, Iterator, Mapping, Sequence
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
             *, fresh: bool = False) -> list[tuple[str, int]]:
    """Run ``tasks`` in ``n_workers`` forked processes, each taking the next task when it has
    done one, inside ``around()``. For each task: its traceback ("" if it passed), and the
    number it returned (0 if it returned none). A task whose process ended before it answered,
    or that no process was left to run, has failed.

    With ``fresh``, every task has a process of its own (``n_workers`` at a time). A process
    copies each page of the shared memory that it touches, if only to count a reference, and
    keeps the copies until it ends: where tasks each read a part of a model of gigabytes, a
    process that runs many of them ends up with a copy of most of it."""
    workers = []  # (process, pipe of the numbers of its tasks, pipe of its answers)

    def start() -> None:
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

    def end(worker) -> None:
        pid, task_w, answers = worker
        workers.remove(worker)
        os.close(task_w)
        answers.close()
        os.waitpid(pid, 0)

    for _ in range(min(n_workers, len(tasks))):
        start()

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
        given = len(workers)
        while busy:
            for answers in select.select(list(busy), [], [])[0]:
                task_w, task = busy.pop(answers)
                line = answers.readline()
                if line.endswith(b"\n"):
                    error, count = json.loads(line)
                    results[task] = error, count
                    if not fresh:
                        give(task_w, answers)
                if fresh:
                    end(next(w for w in workers if w[2] is answers))
                    if given < len(tasks):
                        given += 1
                        start()
                        give(*workers[-1][1:])
    finally:
        for _, task_w, answers in workers:  # (all of them, before one is waited for)
            os.close(task_w)
            answers.close()
        for pid, _, _ in workers:
            os.waitpid(pid, 0)
    return results


@contextlib.contextmanager
def running_beside(task: Callable[[], object]) -> Iterator[Callable[[], None]]:
    """Run ``task`` in a forked process beside the block. The function given waits for it and
    fails with its traceback if it failed; the process has ended when the block has."""
    r, w = os.pipe()
    pid = os.fork()
    if pid == 0:
        error = "the task did not report"
        try:
            gc.disable()
            os.close(r)
            task()
            error = ""
        except BaseException:
            error = traceback.format_exc()
        finally:
            exit_child(w, json.dumps(error).encode())
    os.close(w)
    ended: list[str] = []  # its traceback, or "" if it passed

    def wait() -> None:
        if not ended:
            with os.fdopen(r, "rb") as answer:
                got = answer.read()
            os.waitpid(pid, 0)
            ended.append(json.loads(got) if got else "the forked process ended before it answered")

    def result() -> None:
        wait()
        if ended[0]:
            raise AssertionError(ended[0])

    try:
        yield result
    finally:
        wait()


def run_test_beside(namespace: dict[str, Any], name: str, at_least: int = 3) -> None:
    """Have the test ``name``, whose one fixture is ``tmp_path``, run in a process forked at the
    start of its module (:func:`running_beside`) while the others run in this one, if a run
    without pytest-xdist has selected ``at_least`` of the module's tests. Called at the end of
    a test module with its ``globals()``."""
    test = namespace[name]
    running: list[Callable[[], None]] = []

    @functools.wraps(test)
    def report(tmp_path):
        if running:
            running[0]()
        else:
            test(tmp_path)

    namespace[name] = report

    @pytest.fixture(scope="module", autouse=True)
    def _test_beside(request, tmp_path_factory):
        path = Path(namespace["__file__"])
        names = [item.originalname for item in request.session.items if item.path == path]
        if (name in names and len(names) >= at_least and (os.process_cpu_count() or 1) >= 2
                and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER")):
            with running_beside(functools.partial(test, tmp_path_factory.mktemp(path.stem))) as result:
                running.append(result)
                yield
                running.clear()
        else:
            yield

    namespace["_test_beside"] = _test_beside


def share_module_tests(namespace: dict[str, Any], tests: Mapping[str, Callable[..., object]],
                       warm: Callable[[], object], at_least: int = 6) -> None:
    """Have the tests named in ``tests`` run in up to four forked processes when a run without
    pytest-xdist has selected ``at_least`` of them; each reports what its own process found.

    ``tests[name]`` runs the test in a directory of its own, making its fixtures itself, with the
    arguments of ``pytest.mark.parametrize`` if it has any (each set of them is a test), and
    ``warm()`` makes before the fork what they all read. Called at the end of a test module with
    its ``globals()``."""
    found: dict[str, str] = {}  # test, with the id of its arguments: its traceback, or "" if it passed
    current = [""]

    def reporting(test):
        @functools.wraps(test)
        def report(*args, **kwargs):
            if current[0] not in found:
                return test(*args, **kwargs)
            if found[current[0]]:
                raise AssertionError(found[current[0]])
        return report

    for name in tests:
        namespace[name] = reporting(namespace[name])

    @pytest.fixture(autouse=True)
    def _shared_test_name(request):
        current[0] = request.node.name

    @pytest.fixture(scope="module", autouse=True)
    def _shared_module_tests(request, tmp_path_factory):
        path = Path(namespace["__file__"])
        items = [item for item in request.session.items if item.path == path and item.originalname in tests]
        n_workers = min(4, os.process_cpu_count() or 1)
        if (len(items) >= at_least and n_workers >= 2 and hasattr(os, "fork")
                and not os.environ.get("PYTEST_XDIST_WORKER")):
            warm()
            base = tmp_path_factory.mktemp(path.stem)

            def run(k):
                directory = base / f"{items[k].originalname}-{k}"
                directory.mkdir()
                tests[items[k].originalname](directory, **getattr(items[k], "callspec", _NO_ARGUMENTS).params)

            results = run_pool([functools.partial(run, k) for k in range(len(items))], n_workers)
            found.update((item.name, error) for item, (error, _) in zip(items, results, strict=True))
        yield
        found.clear()

    namespace["_shared_test_name"] = _shared_test_name
    namespace["_shared_module_tests"] = _shared_module_tests


_NO_ARGUMENTS = types.SimpleNamespace(params={})
