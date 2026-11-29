"""Where Lean declarations live: our own (under ``lean/``) and Mathlib's (via the crosswalk).

The site shows every Lean declaration the content names with a link to its source: a file in
this repository for our own declarations (found by a light textual scan of ``lean/``: namespaces
and ``theorem``/``lemma``/``def``/... headers, enough for our Mathlib-style files), or the Mathlib
source file at the pinned commit for declarations recorded in the Mathlib crosswalk.
"""

from __future__ import annotations

import re
from dataclasses import dataclass
from pathlib import Path

_DECL_RE = re.compile(
    r"^\s*(?:@\[[^\]]*\]\s*)?(?:(?:private|protected|noncomputable|nonrec|public|partial|unsafe)\s+)*"
    r"(?:theorem|lemma|def|abbrev|instance|structure|class|inductive|opaque|axiom)\s+([^\s:({\[]+)"
)
_NS_RE = re.compile(r"^\s*namespace\s+(\S+)")
_END_RE = re.compile(r"^\s*end\s+(\S+)")
_SECTION_RE = re.compile(r"^\s*(?:@\[[^\]]*\]\s*)?(?:public\s+|private\s+)?(?:noncomputable\s+)?section\b(?:\s+(\S+))?")


@dataclass(frozen=True)
class LeanLocation:
    path: str  # repository-relative
    line: int


def scan_lean(repo_root: Path, lean_dir: str = "lean") -> dict[str, LeanLocation]:
    """Fully qualified declaration name -> location, for every ``.lean`` file under ``lean/``
    (excluding the Lake build directory)."""
    out: dict[str, LeanLocation] = {}
    root = repo_root / lean_dir
    if not root.is_dir():
        return out
    for path in sorted(root.rglob("*.lean")):
        rel = path.relative_to(repo_root).as_posix()
        if "/.lake/" in "/" + rel:
            continue
        stack: list[tuple[str, str]] = []  # (kind, name)
        for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
            if m := _NS_RE.match(line):
                stack.append(("namespace", m.group(1)))
                continue
            if m := _SECTION_RE.match(line):
                stack.append(("section", m.group(1) or ""))
                continue
            if m := _END_RE.match(line):
                name = m.group(1)
                for i in range(len(stack) - 1, -1, -1):
                    if stack[i][1] == name:
                        del stack[i:]
                        break
                continue
            if re.match(r"^\s*end\s*$", line):
                for i in range(len(stack) - 1, -1, -1):
                    if stack[i][0] == "section" and not stack[i][1]:
                        del stack[i:]
                        break
                continue
            if m := _DECL_RE.match(line):
                name = m.group(1)
                if name.startswith("_root_."):
                    full = name[len("_root_."):]
                else:
                    ns = ".".join(n for k, n in stack if k == "namespace")
                    full = f"{ns}.{name}" if ns else name
                out.setdefault(full, LeanLocation(rel, lineno))
    return out


def find_comment_line(repo_root: Path, rel: str, needle: str) -> int | None:
    """The first line of a repository file containing a ``-- <needle>`` comment."""
    path = repo_root / rel
    if not path.is_file():
        return None
    for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), start=1):
        if line.startswith("-- ") and line[3:].startswith(needle):
            return lineno
    return None
