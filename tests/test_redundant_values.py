"""Tests of topology_by_example.redundant_values on synthetic toy content (written into tmp_path),
and of its git file listing on a throwaway repository."""

import subprocess
from pathlib import Path

from topology_by_example import redundant_values as R
from topology_by_example.content import load_content, space_row


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def prop(root: Path, pid: str) -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\nlean: \"Toy{pid.title()} X\"\n"
          f"forms: {{adjective: {pid}, predicate: is {pid}, negation: is not {pid}, plural: are {pid}, "
          f"plural_negation: are not {pid}}}\n---\nToy property {pid}.\n")


def space(root: Path, sid: str, values: dict, status: str = "proved") -> None:
    write(root / "spaces" / sid / "index.md", f"---\nname: {sid}\nconstruction: base\nlean: null\n---\nToy.\n")
    for pid, v in values.items():
        if v == "unknown":
            write(root / "spaces" / sid / f"{pid}.md", "---\nvalue: unknown\n---\nOpen.\n")
        else:
            write(root / "spaces" / sid / f"{pid}.md",
                  f"---\nvalue: {'true' if v else 'false'}\nstatus: {status}\n---\nToy value.\n")


def implication(root: Path, tid: str, hyps: str, concl: str, status: str = "proved") -> None:
    write(root / "theorems" / f"{tid}.md",
          f"---\nname: {tid}\nkind: implication\nhypotheses: [{hyps}]\nconclusion: {concl}\n"
          f"status: {status}\n---\nToy.\n")


def toy(root: Path) -> Path:
    for p in ("a", "b", "c", "d"):
        prop(root, p)
    implication(root, "a-implies-b", "a", "b")
    implication(root, "c-implies-d", "c", "d", status="claimed")
    implication(root, "d-implies-c", "d", "c", status="claimed")
    space(root, "x", {"a": True, "b": True, "c": "unknown"})  # b is derived from a
    space(root, "y", {"a": False, "b": True})  # nothing derives b
    space(root, "z", {"c": True, "d": True}, status="claimed")  # c and d derive each other
    space(root, "w", {"c": True, "d": True})  # only by claimed theorems: weaker than the stored values
    write(root / "spaces" / "x" / "results" / "lemma.md", "---\nname: A lemma\nstatus: proved\n---\nToy.\n")
    return root


def test_candidates(tmp_path):
    c = load_content(toy(tmp_path))
    cands = R.stored_candidates(c)
    assert ("x", "b") in cands and ("x", "c") not in cands  # unknown values are not candidates
    assert R.stored_candidates(c, ["y"]) == [("y", "a"), ("y", "b")]
    paths = ["spaces/x/b.md", "spaces/x/index.md", "spaces/x/results/lemma.md", "spaces/x/c.md",
             "spaces/x/gone.md", str(tmp_path / "spaces" / "y" / "a.md")]
    assert R.candidates_from_paths(c, paths, root=tmp_path) == [("x", "b"), ("y", "a")]


def test_find_redundant(tmp_path):
    c = load_content(toy(tmp_path))
    before = {sid: dict(sp.values) for sid, sp in c.spaces.items()}
    found = R.find_redundant(c, R.stored_candidates(c))
    assert {(r.space, r.property) for r in found} == {("x", "b"), ("z", "c"), ("z", "d")}
    xb = next(r for r in found if r.space == "x")
    assert (xb.value, xb.theorem) == (True, "a-implies-b")
    # each tested alone: both of z's values are listed; greedily, only the first can go
    greedy = R.find_redundant(c, R.stored_candidates(c), greedy=True)
    assert {(r.space, r.property) for r in greedy} == {("x", "b"), ("z", "c")}
    # the content is left as it was
    assert {sid: dict(sp.values) for sid, sp in c.spaces.items()} == before
    assert space_row(c, "x").derivations["b"].asserted


def test_changed_value_paths(tmp_path):
    def git(*args):
        subprocess.run(["git", "-c", "user.name=t", "-c", "user.email=t@example.invalid", *args],
                       cwd=tmp_path, check=True, capture_output=True)

    git("init", "-q")
    write(tmp_path / "content/spaces/x/a.md", "old\n")
    write(tmp_path / "content/spaces/x/b.md", "same\n")
    write(tmp_path / "content/spaces/x/gone.md", "x\n")
    write(tmp_path / "other.md", "x\n")
    git("add", ".")
    git("commit", "-q", "-m", "base")
    write(tmp_path / "content/spaces/x/a.md", "new\n")
    write(tmp_path / "content/spaces/y/c.md", "untracked\n")
    write(tmp_path / "other.md", "changed\n")
    (tmp_path / "content/spaces/x/gone.md").unlink()
    assert R.changed_value_paths("HEAD", root=tmp_path) == ["content/spaces/x/a.md", "content/spaces/y/c.md"]
