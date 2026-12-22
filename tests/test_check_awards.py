"""Unit tests for tools/check_awards.py (no Lean needed)."""

from __future__ import annotations

import importlib.util
import sys
from pathlib import Path

import pytest

from topology_by_example.yaml_load import safe_load_yaml

_SCRIPT = Path(__file__).parents[1] / "tools" / "check_awards.py"
_spec = importlib.util.spec_from_file_location("check_awards", _SCRIPT)
gen = importlib.util.module_from_spec(_spec)
sys.modules["check_awards"] = gen
_spec.loader.exec_module(gen)


def test_declared_names_track_namespaces_sections_and_comments():
    text = """
/-! doc with theorem fake -/
namespace A.B
theorem t1 : True := trivial
section
@[simp] theorem t2 : True := trivial
end
-- theorem commented : True
/- theorem blocked : True /- nested -/ -/
protected def C.t3 : Nat := 0
theorem _root_.Top.t4 : True := trivial
end A.B
noncomputable def t5 : Nat := 0
"""
    assert gen._declared_names(text) == ["A.B.t1", "A.B.t2", "A.B.C.t3", "Top.t4", "t5"]


def test_declared_names_handle_a_namespace_wrapped_onto_the_next_line():
    text = """
public section
namespace
  Very.Long.Name
theorem t : True := trivial
end Very.Long.Name
end
"""
    assert gen._declared_names(text) == ["Very.Long.Name.t"]


def _record(resolution: str, forcing: str = "", **kw) -> object:
    return gen.Record("TBE-OP-0001", resolution, "Sol.thm", forcing, "Cat.P", "Cat", **kw)


def request(*records):
    modules = {n: [n.split(".")[0]] for r in records for n in (r.declaration, r.forcing) if n}
    return gen.request(records, modules)


def test_awards_preserve_statement_side_and_hypotheses():
    records = [_record("proved"), _record("disproved"), _record("literature_resolution"),
               _record("independent", "F.model"), _record("consistent_not", "F.model", side="consistent_not"),
               _record("equivalent", other="Cat.Q", other_module="Cat", negated=True)]
    imports, awards = request(*records)
    assert {"Cat", "Sol", "F"} <= set(imports)
    assert [a["side"] for a in awards] == ["proved", "disproved", "resolved", "independent",
                                          "consistent_not", "equivalent"]
    assert awards[-1]["other"] == "Cat.Q" and awards[-1]["negated"]
    assert awards[-2]["forcing"] == "F.model"
    assert all(a["declaration"] == "Sol.thm" and a["statement"] == "Cat.P" for a in awards)


def test_awards_reject_missing_evidence_and_wrong_model_questions():
    request(_record("literature_resolution", "F.c", side="consistent_not", model_question="consistent_not"))
    for r in (_record("independent"), _record("equivalent"),
              _record("literature_resolution", "F.c", side="consistent", model_question="consistent_not"),
              _record("equivalent", other="Cat.Q", model_question="consistent"),
              _record("equivalent", other="Cat.Q", other_model_question="consistent")):
        with pytest.raises(ValueError):
            request(r)


def test_orphan_report_finds_unawarded_statements(tmp_path):
    import json

    cat = tmp_path / "catalogue.json"
    cat.write_text(json.dumps({"problems": [
        {"id": "TBE-OP-0001", "lean_name": "Cat.Alpha"}, {"id": "TBE-OP-0002", "lean_name": "Cat.Beta"},
        {"id": "TBE-OP-0003", "lean_name": "Cat.Gamma"}, {"id": "TBE-OP-0004", "lean_name": "Cat.Delta"}]}))
    sols = tmp_path / "solutions"
    sols.mkdir()
    (sols / "TBE-OP-0003.yaml").write_text("problem_id: TBE-OP-0003\n")
    lean = tmp_path / "lean-solutions"
    lean.mkdir()
    (lean / "A.lean").write_text("""namespace S
theorem a : ¬ Cat.Alpha := sorry
theorem b (h : Cat.Delta) : Beta := sorry
theorem c : Cat.Gamma := sorry
def d : IndependentOfZFC Cat.Delta := sorry
theorem e (h : Cat.Alpha) : True := trivial
end S
""")
    found = {o["problem_id"]: o for o in gen.find_orphans(cat, sols, lean)}
    assert set(found) == {"TBE-OP-0001", "TBE-OP-0002", "TBE-OP-0004"}  # 0003 has an award
    assert found["TBE-OP-0001"]["exact"] == ["S.a"]
    assert found["TBE-OP-0002"]["exact"] == [] and found["TBE-OP-0002"]["mentions"] == ["S.b"]
    assert found["TBE-OP-0004"]["exact"] == ["S.d"]


def test_checks_every_award():
    import os

    records = gen.load_records()
    paths = sorted(gen.SOLUTIONS.glob("*.yaml"))
    n_workers = min(4, os.process_cpu_count() or 1)
    if n_workers > 1 and len(paths) >= 256 and hasattr(os, "fork") and not os.environ.get("PYTEST_XDIST_WORKER"):
        children: list[tuple[int, int]] = []
        for idx in range(n_workers):
            chunk = paths[idx::n_workers]
            r_fd, w_fd = os.pipe()
            pid = os.fork()
            if pid == 0:
                os.close(r_fd)
                try:
                    n = 0
                    for path in chunk:
                        raw = safe_load_yaml(path.read_text(encoding="utf-8"))
                        n += len(raw["awards"]) if "awards" in raw else 1
                    os.write(w_fd, f"OK:{n}".encode("ascii"))
                    os.close(w_fd)
                    os._exit(0)
                except BaseException as exc:
                    os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                    os.close(w_fd)
                    os._exit(1)
            os.close(w_fd)
            children.append((pid, r_fd))
        expected = 0
        errors: list[str] = []
        for pid, r_fd in children:
            parts = []
            while data := os.read(r_fd, 65536):
                parts.append(data)
            os.close(r_fd)
            _, status = os.waitpid(pid, 0)
            msg = b"".join(parts).decode("utf-8", errors="replace")
            if status != 0 or not msg.startswith("OK:"):
                errors.append(msg or f"worker exited with status {status}")
            else:
                expected += int(msg[3:])
        if errors:
            raise AssertionError("; ".join(errors))
    else:
        expected = 0
        for path in paths:
            raw = safe_load_yaml(path.read_text(encoding="utf-8"))  # (what ``yaml.safe_load`` gives)
            expected += len(raw["awards"]) if "awards" in raw else 1
    assert len(records) == expected > 0
    _, awards = request(*records)
    assert [a["label"] for a in awards] == [r.label for r in records]
