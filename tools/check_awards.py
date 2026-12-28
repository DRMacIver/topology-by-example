"""Check solution claims against the compiled library, or report potential orphans."""

from __future__ import annotations

import argparse
import subprocess
import json
import re
import sys
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

import yaml

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "src"))

from topology_by_example.open_problems import parse_solution_file  # noqa: E402

REPO_ROOT = Path(__file__).resolve().parents[1]
LEAN_DIR = REPO_ROOT / "lean"
CATALOGUE = REPO_ROOT / "notes" / "open-problems-survey" / "catalogue.json"
SOLUTIONS = REPO_ROOT / "data" / "open-problems" / "solutions"
DEFAULT_OUT = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Solutions" / "LinkCheck"
BRIDGE_MODULE = "TopologyByExample.Forcing.Certificates.Basic"
SUPERCOMPACT_MODULE = "TopologyByExample.Axioms.Independence.PFA"
SOLUTIONS_LEAN = LEAN_DIR / "TopologyByExample" / "OpenProblems" / "Solutions"
AXIOMS_MODULE = "TopologyByExample.Crosswalk.AssertDecl"
FORCING_NS = "TopologyByExample.Forcing"

# Lean source roots: (directory under lean/, module prefix it holds).
SOURCE_ROOTS = (
    ("TopologyByExample", "TopologyByExample"),
    ("OAI", "OAI"),
    ("Vaught", ""),
    ("HilbertSmith", ""),
)

_DECL_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|public|noncomputable|nonrec|unsafe|partial|"
    r"scoped|local|meta)\s+)*"
    r"(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|axiom|opaque|irreducible_def)"
    r"\s+(?P<name>[^\s:({\[⦃]+)"
)
_QUICK_RE = re.compile(
    r"^[^\n]*?\b(?:theorem|lemma|def|abbrev|structure|class|inductive|instance|axiom|opaque|"
    r"irreducible_def)\s+([^\s:({\[⦃]+)",
    re.M,
)
_NAMESPACE_RE = re.compile(r"^namespace\s+(\S+)")
# A ``namespace`` keyword whose name is wrapped onto the following line(s).
_NAMESPACE_WRAP_RE = re.compile(r"^namespace[ \t]*\n\s*(?=\S)", re.M)
_SECTION_RE = re.compile(r"^(?:@\[[^\]]*\]\s*)*(?:(?:public|noncomputable|private)\s+)*section\b")
_MUTUAL_RE = re.compile(r"^mutual\b")
_END_RE = re.compile(r"^end(?:\s+(\S+))?\s*$")


@dataclass(frozen=True)
class Record:
    problem_id: str
    resolution: str
    declaration: str
    forcing: str
    statement: str
    statement_module: str
    # What the award establishes (``open_problems.VALID_SIDES``); see the module docstring.
    side: str = ""
    # For ``side == "equivalent"``: the other problem's statement and module, and the polarity.
    other: str = ""
    other_module: str = ""
    negated: bool = False
    # The award's position among the problem's awards (1-based) and their number.
    index: int = 1
    count: int = 1
    # The side that answers the problem (and, for an equivalence, the other problem) if it is a
    # model question.
    model_question: str = ""
    other_model_question: str = ""

    def __post_init__(self) -> None:
        if not self.side:
            default = {"proved": "proved", "disproved": "disproved", "independent": "independent",
                       "consistent": "consistent", "equivalent": "equivalent"}
            object.__setattr__(self, "side", default.get(self.resolution, "resolved"))

    @property
    def refusal(self) -> str:
        """Why the award cannot count on a model question, or ``""``."""
        opposite = {"consistent": "consistent_not", "consistent_not": "consistent"}
        if self.model_question and self.side == opposite[self.model_question]:
            return (f"{self.problem_id} is a model question answered only by `{self.model_question}`; "
                    f"a `{self.side}` award does not count")
        if self.side == "equivalent" and (self.model_question or self.other_model_question):
            return f"{self.problem_id}: an equivalence cannot merge into or out of a model question"
        return ""

    @property
    def label(self) -> str:
        award = f" award {self.index}" if self.count > 1 else ""
        side = f", {self.side}" if self.side not in (self.resolution, "resolved") else ""
        return f"{self.problem_id}{award} ({self.resolution}{side})"


def load_records(catalogue: Path = CATALOGUE, solutions: Path = SOLUTIONS) -> list[Record]:
    from topology_by_example.open_problems import (
        _get_parsed_catalogue_fast,
        load_solutions,
        read_catalogue_json,
    )

    fast = _get_parsed_catalogue_fast(catalogue)
    if fast is not None:
        # Fast Rust-parsed catalogue tuple: (pid, ..., ln=18, lm=19, ..., mq=27)
        problems_fast: dict[str, tuple[str, str, str]] = {
            t[0]: (str(t[18]).strip(), str(t[19]).strip(), str(t[27] or "").strip())
            for t in fast[0][5]
        }
        get_meta = lambda pid: problems_fast.get(pid, ("", "", ""))  # noqa: E731
        req_meta = lambda pid: problems_fast[pid]  # noqa: E731
    else:
        problems = {p["id"]: p for p in read_catalogue_json(catalogue)["problems"]}
        get_meta = lambda pid: (  # noqa: E731
            str(problems[pid].get("lean_name") or "").strip(),
            str(problems[pid].get("lean_module") or "").strip(),
            str(problems[pid].get("model_question") or "").strip(),
        ) if pid in problems else ("", "", "")
        req_meta = lambda pid: (  # noqa: E731
            str(problems[pid]["lean_name"]).strip(),
            str(problems[pid]["lean_module"]).strip(),
            str(problems[pid].get("model_question") or "").strip(),
        )
    out = []
    by_pid: dict[str, list] = defaultdict(list)
    for award in load_solutions(solutions):
        by_pid[award.problem_id].append(award)
    for pid in sorted(by_pid):
        awards = by_pid[pid]
        stmt, stmt_mod, mq = req_meta(pid)
        for i, a in enumerate(awards, 1):
            other_ln, other_lm, other_mq = get_meta(a.equivalent_to) if a.equivalent_to else ("", "", "")
            out.append(Record(
                problem_id=a.problem_id,
                resolution=a.resolution,
                declaration=a.lean_declaration,
                forcing=a.forcing_declaration,
                statement=stmt,
                statement_module=stmt_mod,
                side=a.side,
                other=other_ln,
                other_module=other_lm,
                negated=a.negated,
                index=i,
                count=len(awards),
                model_question=mq,
                other_model_question=other_mq,
            ))
    return out


def _strip_comments(text: str) -> str:
    """Remove (nested) block comments and line comments, keeping line breaks."""
    out: list[str] = []
    i, n, depth = 0, len(text), 0
    while i < n:
        if text.startswith("/-", i):
            depth += 1
            i += 2
        elif depth and text.startswith("-/", i):
            depth -= 1
            i += 2
        elif depth:
            if text[i] == "\n":
                out.append("\n")
            i += 1
        elif text.startswith("--", i):
            j = text.find("\n", i)
            i = n if j < 0 else j
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def _declared_names(text: str) -> list[str]:
    """Full names declared at the top level of a Lean file, tracking namespaces and sections."""
    scopes: list[tuple[str, list[str]]] = []
    names = []
    for line in _NAMESPACE_WRAP_RE.sub("namespace ", _strip_comments(text)).splitlines():
        line = line.rstrip()
        if m := _NAMESPACE_RE.match(line):
            scopes.append(("namespace", m.group(1).split(".")))
        elif _SECTION_RE.match(line) or _MUTUAL_RE.match(line):
            scopes.append(("section", []))
        elif m := _END_RE.match(line):
            if scopes:
                scopes.pop()
        elif m := _DECL_RE.match(line):
            name = m.group("name")
            if name.startswith("_root_."):
                names.append(name.removeprefix("_root_."))
                continue
            prefix = [part for kind, parts in scopes if kind == "namespace" for part in parts]
            names.append(".".join(prefix + [name]))
    return names


def _module_of(path: Path) -> str:
    rel = path.relative_to(LEAN_DIR).with_suffix("")
    parts = rel.parts
    if parts[0] in ("Vaught", "HilbertSmith"):
        parts = parts[1:]
    return ".".join(parts)


def resolve_modules(names: set[str], lean_dir: Path = LEAN_DIR) -> dict[str, list[str]]:
    """Map each wanted declaration name to the module(s) whose source declares it."""
    if not names:
        return {}
    try:
        from topology_by_example import _query
        native = getattr(_query, "resolve_lean_decl_modules", None)
    except Exception:
        native = None
    if native is not None:
        raw = native(
            str(lean_dir),
            [sub for sub, _ in SOURCE_ROOTS],
            list(names),
            str(DEFAULT_OUT),
        )
        found: dict[str, list[str]] = defaultdict(list)
        for k, v in raw.items():
            found[k] = v
        return found
    shorts = {n.rsplit(".", 1)[-1] for n in names}
    found = defaultdict(list)
    for sub, _ in SOURCE_ROOTS:
        root = lean_dir / sub
        if not root.is_dir():
            continue
        for path in sorted(root.rglob("*.lean")):
            if ".lake" in path.parts or "Generated" in path.parts:
                continue
            if path.is_relative_to(DEFAULT_OUT):
                continue
            text = path.read_text(encoding="utf-8", errors="replace")
            # Cheap prefilter: some declaration line ends in a wanted short name.
            if not any(m.group(1).rsplit(".", 1)[-1] in shorts for m in _QUICK_RE.finditer(text)):
                continue
            module = _module_of(path)
            for name in _declared_names(text):
                if name in names:
                    found[name].append(module)
    return found


_THEOREM_RE = re.compile(
    r"^(?:@\[[^\]]*\]\s*)*(?:(?:private|protected|public|noncomputable)\s+)*(?:theorem|lemma|def|abbrev)\s+"
    r"(?P<name>[^\s:({\[⦃]+)(?P<rest>.*)$"
)


def solution_signatures(root: Path = SOLUTIONS_LEAN) -> list[tuple[str, str, str]]:
    """``(full name, signature text, file)`` for every theorem or definition under
    ``OpenProblems/Solutions/``
    (the generated checks excluded); the signature runs up to the first ``:=``."""
    out = []
    for path in sorted(root.rglob("*.lean")):
        if path.is_relative_to(DEFAULT_OUT):
            continue
        lines = _strip_comments(path.read_text(encoding="utf-8", errors="replace")).splitlines()
        scopes: list[list[str]] = []
        for i, line in enumerate(lines):
            line = line.rstrip()
            if m := _NAMESPACE_RE.match(line):
                scopes.append(m.group(1).split("."))
            elif _SECTION_RE.match(line) or _MUTUAL_RE.match(line):
                scopes.append([])
            elif _END_RE.match(line):
                if scopes:
                    scopes.pop()
            elif m := _THEOREM_RE.match(line):
                sig = [m.group("rest")]
                j = i + 1
                while ":=" not in sig[-1] and not sig[-1].rstrip().endswith(" where") and j < min(len(lines), i + 40):
                    sig.append(lines[j])
                    j += 1
                text = " ".join(" ".join(sig).split(":=", 1)[0].split())
                name = m.group("name").removeprefix("_root_.")
                prefix = [] if m.group("name").startswith("_root_.") else [x for sc in scopes for x in sc]
                rel = path.relative_to(REPO_ROOT) if path.is_relative_to(REPO_ROOT) else path
                out.append((".".join(prefix + [name]), text, str(rel)))
    return out


def find_orphans(catalogue: Path = CATALOGUE, solutions: Path = SOLUTIONS,
                 root: Path = SOLUTIONS_LEAN) -> list[dict[str, object]]:
    """Catalogue problems with no award whose statement a solution theorem's signature mentions.

    A cheap textual heuristic, for a report: ``exact`` when the signature has no binders and its
    type is the statement or its negation (possibly qualified or parenthesised), else
    ``mentions`` when the statement's name occurs in the conclusion after the last top-level
    colon of the signature (hypotheses alone do not count)."""
    problems = json.loads(catalogue.read_text(encoding="utf-8"))["problems"]
    awarded = {p.stem for p in solutions.glob("*.yaml")}
    by_short: dict[str, list[dict]] = defaultdict(list)
    for p in problems:
        if p["id"] not in awarded:
            by_short[str(p["lean_name"]).rsplit(".", 1)[-1]].append(p)
    word = re.compile(r"(?<![\w.'])(?:[\w']+\.)*([\w']+)(?![\w'])")
    found: dict[str, dict[str, object]] = {}
    for name, sig, path in solution_signatures(root):
        conclusion = sig
        depth, cut = 0, -1
        for k, ch in enumerate(sig):
            if ch in "([{⦃⟨":
                depth += 1
            elif ch in ")]}⦄⟩":
                depth -= 1
            elif ch == ":" and depth == 0 and sig[k:k + 2] != ":=":
                cut = k
        if cut >= 0:
            conclusion = sig[cut + 1:]
        has_binders = cut > 0 and sig[:cut].strip() != ""
        for m in word.finditer(conclusion):
            for prob in by_short.get(m.group(1), ()):
                bare = conclusion.strip().strip("()").strip()
                bare = re.sub(r"^(?:[\w.]*\.)?(?:IndependentOfZFC|ConsistentWithZFC|"
                              r"ConsistentRelativeToSupercompact)\b", "", bare).strip().strip("()").strip()
                bare = bare[1:].strip() if bare.startswith("¬") else bare
                single = re.fullmatch(rf"(?:[\w']+\.)*{re.escape(m.group(1))}", bare.strip("() "))
                kind = "exact" if not has_binders and single else "mentions"
                hit = found.setdefault(prob["id"], {"problem_id": prob["id"], "statement": prob["lean_name"],
                                                     "exact": [], "mentions": []})
                bucket = hit[kind]
                assert isinstance(bucket, list)
                if name not in bucket:
                    bucket.append(name)
                hit.setdefault("files", set()).add(path)  # type: ignore[union-attr]
    out = []
    for pid in sorted(found):
        hit = found[pid]
        hit["files"] = sorted(hit["files"])  # type: ignore[arg-type]
        out.append(hit)
    return out


def report_orphans(fmt: str) -> int:
    orphans = find_orphans()
    if fmt == "json":
        print(json.dumps(orphans, indent=2, ensure_ascii=False))
        return 0
    exact = [o for o in orphans if o["exact"]]
    print(f"{len(orphans)} problem(s) with no award are mentioned in a solution theorem's conclusion; "
          f"{len(exact)} look like an exact proof of P or ¬ P. (Report only: crediting is the owner's call.)")
    for o in sorted(orphans, key=lambda o: (not o["exact"], o["problem_id"])):
        names = o["exact"] or o["mentions"]
        tag = "exact" if o["exact"] else "mentions"
        print(f"{o['problem_id']}\t{tag}\t{o['statement']}\t{', '.join(names)}\t{', '.join(o['files'])}")
    return 0


def _record_payload(records, modules):
    """Build per-claim dicts and exact required module lists for each award."""
    base = (BRIDGE_MODULE, SUPERCOMPACT_MODULE)
    all_imports = set(base)
    claims = []
    claim_modules = []
    for record in records:
        if record.refusal:
            raise ValueError(record.refusal)
        if record.side == "equivalent" and not record.other:
            raise ValueError(f"{record.label} needs a second catalogue statement")
        if record.side == "independent" and not record.forcing:
            raise ValueError(f"{record.label} needs a forcing declaration")
        req = set(base)
        req.add(record.statement_module)
        if record.other_module:
            req.add(record.other_module)
        for name in (record.declaration, record.forcing):
            if name:
                req.add(modules[name][0])
        all_imports.update(req)
        claims.append({key: getattr(record, key) for key in
                       ("label", "statement", "declaration", "side", "forcing", "other", "negated")})
        claim_modules.append(sorted(req))
    return sorted(all_imports), claims, claim_modules


def request(records, modules):
    """Only identifiers and claimed sides cross the process boundary."""
    imports, claims, _ = _record_payload(records, modules)
    return imports, claims


def _olean_exists(mod: str, lean_dir: Path = LEAN_DIR) -> bool:
    rel = Path(*mod.split(".")).with_suffix(".olean")
    return (lean_dir / ".lake" / "build" / "lib" / "lean" / rel).is_file()


def _run_lean_awards(imports: list[str], claims: list[dict]) -> int:
    payload_text = json.dumps([imports, claims], ensure_ascii=False)
    return subprocess.run(
        ["lake", "env", "lean", "--run", "../tools/check_awards.lean"],
        cwd=LEAN_DIR, input=payload_text, text=True,
    ).returncode


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--only", nargs="+")
    parser.add_argument("--orphans", action="store_true")
    parser.add_argument("--format", choices=("text", "json"), default="text")
    parser.add_argument("--dump-payload", type=Path, default=None)
    parser.add_argument("--use-payload", type=Path, default=None)
    parser.add_argument("--incremental-state", type=Path, default=None)
    parser.add_argument("--final", action="store_true")
    parser.add_argument("--min-batch", type=int, default=200)
    args = parser.parse_args(argv)
    if args.orphans:
        return report_orphans(args.format)
    claim_modules: list[list[str]] | None = None
    if args.use_payload is not None:
        raw = json.loads(args.use_payload.read_text(encoding="utf-8"))
        if isinstance(raw, dict):
            imports = raw["imports"]
            claims = raw["claims"]
            claim_modules = raw.get("claim_modules")
        else:
            imports, claims = raw
    else:
        records = load_records()
        if args.only:
            records = [r for r in records if r.problem_id in args.only]
            if missing := set(args.only) - {r.problem_id for r in records}:
                parser.error("unknown awards " + ", ".join(sorted(missing)))
        names = {n for r in records for n in (r.declaration, r.forcing) if n}
        modules = resolve_modules(names)
        if missing := names - set(modules):
            parser.error("no source declares " + ", ".join(sorted(missing)))
        imports, claims, claim_modules = _record_payload(records, modules)
        if args.dump_payload is not None:
            args.dump_payload.write_text(
                json.dumps(
                    {"imports": imports, "claims": claims, "claim_modules": claim_modules},
                    ensure_ascii=False,
                ),
                encoding="utf-8",
            )
            return 0

    if args.incremental_state is not None and claim_modules is not None:
        sig = [len(claims), claims[0]["label"] if claims else "", claims[-1]["label"] if claims else ""]
        done_indices: set[int] = set()
        if args.incremental_state.is_file():
            state = json.loads(args.incremental_state.read_text(encoding="utf-8"))
            if state.get("sig") == sig:
                done_indices = {int(i) for i in state.get("done", []) if 0 <= int(i) < len(claims)}

        if not args.final:
            olean_cache: dict[str, bool] = {}

            def ready(mod: str) -> bool:
                if mod not in olean_cache:
                    olean_cache[mod] = _olean_exists(mod)
                return olean_cache[mod]

            batch_idx = [
                i for i, req in enumerate(claim_modules)
                if i not in done_indices and all(ready(m) for m in req)
            ]
            if len(batch_idx) < args.min_batch:
                print(
                    f"Skipping early awards batch: {len(batch_idx)} ready (< {args.min_batch})",
                    flush=True,
                )
                return 0
            batch_imports = sorted({m for i in batch_idx for m in claim_modules[i]})
            batch_claims = [claims[i] for i in batch_idx]
            rc = _run_lean_awards(batch_imports, batch_claims)
            if rc != 0:
                return rc
            done_indices.update(batch_idx)
            tmp = args.incremental_state.with_suffix(".json.tmp")
            tmp.write_text(
                json.dumps({"sig": sig, "done": sorted(done_indices)}),
                encoding="utf-8",
            )
            tmp.replace(args.incremental_state)
            print(
                f"Early awards verified: +{len(batch_idx)} "
                f"({len(done_indices)}/{len(claims)} cumulative)",
                flush=True,
            )
            return 0

        rem_idx = [i for i in range(len(claims)) if i not in done_indices]
        if len(done_indices) + len(rem_idx) != len(claims):
            raise AssertionError("Incremental awards partition mismatch")
        if not rem_idx:
            print(f"Checked 0 remaining solution awards ({len(claims)} total verified)", flush=True)
            return 0
        rem_imports = sorted({m for i in rem_idx for m in claim_modules[i]})
        rem_claims = [claims[i] for i in rem_idx]
        rc = _run_lean_awards(rem_imports, rem_claims)
        if rc == 0 and done_indices:
            print(
                f"Verified all {len(claims)} solution awards "
                f"({len(done_indices)} early + {len(rem_idx)} final)",
                flush=True,
            )
        return rc

    return _run_lean_awards(imports, claims)


if __name__ == "__main__":
    sys.exit(main())
