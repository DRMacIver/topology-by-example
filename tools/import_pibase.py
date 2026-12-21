# /// script
# requires-python = ">=3.11"
# dependencies = ["pyyaml>=6.0"]
# ///
"""Import a pinned snapshot of the pi-Base data repository as a source layer.

Reads a local clone of https://github.com/pi-base/data (default
``work/pi-base/data``) at whatever commit is checked out, and writes a faithful,
deterministic conversion of it to ``data/sources/pi-base/`` (or ``--out``):

* ``properties.yaml``  one record per property (``properties/P*.md``)
* ``spaces.yaml``      one record per space (``spaces/S*/README.md``)
* ``theorems.yaml``    one record per theorem (``theorems/T*.md``)
* ``traits.yaml``      one record per asserted trait (``spaces/S*/properties/P*.md``)
* ``snapshot.yaml``    repository URL, commit, commit date, import date, counts,
                       and any problems met while converting
* ``LICENSE.md``, ``CITATION.cff``  copied verbatim from the clone

Records are sorted by id and fields come in a fixed order, so re-importing the
same commit reproduces the files byte for byte (given the same
``--import-date``). The hand-written ``README.md`` and ``NOTICE.md`` of the layer
are never touched.

The clone is treated as untrusted data: files are only read and parsed, and
nothing from it is executed. The commit hash and date are read with ``git log``
(with hooks and fsmonitor disabled); no other git command is run.

Front matter is parsed with YAML's *base* loader, so every scalar stays the
exact text written upstream (``zb: 0389.54004`` stays a string, not a float).
Only fields with a known type are converted: ``value`` and formula atoms to
booleans, ``counterexamples_id`` to an int, ``ambiguous_construction`` to a
boolean. Front-matter fields the importer does not model are kept under
``extra``; front-matter lines carrying YAML comments (e.g. ``# additional_axioms:
CH`` on S147/S148) are kept verbatim under ``front_matter_comments``. The
Markdown body is kept verbatim except that leading and trailing whitespace is
trimmed (as upstream's own compiler does).

Usage::

    uv run tools/import_pibase.py [--clone work/pi-base/data] [--out data/sources/pi-base]
                                  [--import-date YYYY-MM-DD]
"""

from __future__ import annotations

import argparse
import datetime as dt
import os
import re
import subprocess
import sys
from pathlib import Path

import yaml

REPO_ROOT = Path(__file__).resolve().parents[1]
DEFAULT_CLONE = REPO_ROOT / "work" / "pi-base" / "data"
DEFAULT_OUT = REPO_ROOT / "data" / "sources" / "pi-base"
REPO_URL = "https://github.com/pi-base/data"
LIVE_SITE = "https://topology.pi-base.org"

GENERATED_FILES = (
    "snapshot.yaml",
    "properties.yaml",
    "spaces.yaml",
    "theorems.yaml",
    "traits.yaml",
    "LICENSE.md",
    "CITATION.cff",
)
COPIED_FILES = {"LICENSE.md": "LICENSE.md", "CITATION.cff": "CITATION.cff"}

PROPERTY_FIELDS = ("uid", "name", "aliases", "refs")
SPACE_FIELDS = ("uid", "name", "aliases", "counterexamples_id", "ambiguous_construction", "refs")
THEOREM_FIELDS = ("uid", "if", "then", "refs")
TRAIT_FIELDS = ("space", "property", "value", "refs")

NULL_WORDS = {"null", "Null", "NULL", "~", ""}
TRUE_WORDS = {"true", "True", "TRUE"}
FALSE_WORDS = {"false", "False", "FALSE"}


class ImportError_(Exception):
    pass


# ---------------------------------------------------------------------------
# Reading


def split_front_matter(text: str, where: str) -> tuple[list[str], str]:
    """Return (front-matter lines, body) of a Markdown file with ``---`` delimiters."""
    lines = text.split("\n")
    if not lines or lines[0].rstrip("\r") != "---":
        raise ImportError_(f"{where}: does not start with a '---' front-matter line")
    for i in range(1, len(lines)):
        if lines[i].rstrip("\r") == "---":
            return lines[1:i], "\n".join(lines[i + 1 :])
    raise ImportError_(f"{where}: front matter is not closed by a '---' line")


_COMMENT_RE = re.compile(r"(^|\s)#")


def comment_lines(front: list[str]) -> list[str]:
    """Front-matter lines that carry a YAML comment (full-line or trailing).

    A ``#`` starts a comment at the start of a line or after whitespace, outside
    quotes; ``Cofinality#Cofinality`` in a URL is not a comment.
    """
    out = []
    for line in front:
        if "#" not in line:
            continue
        in_single = in_double = False
        for i, ch in enumerate(line):
            if ch == "'" and not in_double:
                in_single = not in_single
            elif ch == '"' and not in_single:
                in_double = not in_double
            elif ch == "#" and not in_single and not in_double and (i == 0 or line[i - 1].isspace()):
                out.append(line.rstrip())
                break
    return out


_BASE_LOADER = getattr(yaml, "CBaseLoader", yaml.BaseLoader)
_SIMPLE_KEY_RE = re.compile(r"^[A-Za-z_][A-Za-z0-9_-]*$")
_YAML_SPECIAL_FIRST = frozenset("'\"[{|>&*!%@`?-:#")


def _try_fast_front(front: list[str]) -> dict[str, str] | None:
    """Fast path for simple flat ``key: plain_scalar`` front matter matching YAML BaseLoader."""
    out: dict[str, str] = {}
    for line in front:
        s = line.rstrip("\r")
        if not s:
            continue
        c0 = s[0]
        if c0 == " " or c0 == "\t":
            return None
        if c0 == "#":
            continue
        colon = s.find(":")
        if colon <= 0:
            return None
        key = s[:colon]
        if not _SIMPLE_KEY_RE.match(key):
            return None
        rest = s[colon + 1 :]
        if not rest:
            out[key] = ""
            continue
        if rest[0] != " ":
            return None
        val = rest.lstrip(" ")
        if not val or val[0] == "#":
            out[key] = ""
            continue
        if val[0] in _YAML_SPECIAL_FIRST or "\t" in val:
            return None
        if ": " in val or val.endswith(":"):
            return None
        if " #" in val:
            return None
        out[key] = val.rstrip(" ")
    return out


def load_front(front: list[str], where: str) -> dict:
    fast = _try_fast_front(front)
    if fast is not None:
        return fast
    try:
        data = yaml.load("\n".join(front), Loader=_BASE_LOADER)  # noqa: S506 - BaseLoader builds no objects
    except yaml.YAMLError as exc:
        raise ImportError_(f"{where}: invalid front matter: {exc}") from exc
    if data is None:
        return {}
    if not isinstance(data, dict):
        raise ImportError_(f"{where}: front matter is not a mapping")
    return data


# ---------------------------------------------------------------------------
# Conversion of typed fields


def to_bool(value, where: str, notes: list[str]):
    if isinstance(value, str) and value in NULL_WORDS:
        return None
    if isinstance(value, str) and value in TRUE_WORDS:
        return True
    if isinstance(value, str) and value in FALSE_WORDS:
        return False
    notes.append(f"{where}: expected a boolean, kept as written: {value!r}")
    return value


def to_int(value, where: str, notes: list[str]):
    if isinstance(value, str) and value in NULL_WORDS:
        return None
    if isinstance(value, str) and re.fullmatch(r"[0-9]+", value):
        return int(value)
    notes.append(f"{where}: expected an integer, kept as written: {value!r}")
    return value


def to_formula(value, where: str, notes: list[str]):
    """Convert a formula as written (and/or lists, single-key atoms) with boolean atoms."""
    if isinstance(value, dict):
        if set(value) in ({"and"}, {"or"}):
            (op,) = value
            subs = value[op]
            if not isinstance(subs, list):
                notes.append(f"{where}: {op!r} should hold a list, kept as written")
                return value
            return {op: [to_formula(s, where, notes) for s in subs]}
        return {k: to_bool(v, f"{where} atom {k}", notes) for k, v in value.items()}
    notes.append(f"{where}: formula is not a mapping, kept as written: {value!r}")
    return value


def to_str_list(value, where: str, notes: list[str]):
    if value is None or (isinstance(value, str) and value in NULL_WORDS):
        return []
    if isinstance(value, list):
        return value
    notes.append(f"{where}: expected a list, kept as written: {value!r}")
    return value


def record(front: dict, fields: tuple[str, ...], comments: list[str], text_key: str, text: str) -> dict:
    out = {k: front[k] for k in fields if k in front}
    extra = {k: v for k, v in front.items() if k not in fields}
    if extra:
        out["extra"] = dict(sorted(extra.items()))
    if comments:
        out["front_matter_comments"] = comments
    out[text_key] = text
    return out


def read_file(path: Path, clone: Path) -> tuple[dict, list[str], str, str]:
    rel = path.relative_to(clone).as_posix()
    text = path.read_text(encoding="utf-8")
    front, body = split_front_matter(text, rel)
    return load_front(front, rel), comment_lines(front), body.strip(), rel


def convert(clone: Path, notes: list[str]) -> dict[str, list[dict]]:
    props, spaces, theorems, traits = [], [], [], []

    for path in sorted((clone / "properties").glob("*.md")):
        front, comments, body, rel = read_file(path, clone)
        if "aliases" in front:
            front["aliases"] = to_str_list(front["aliases"], f"{rel} aliases", notes)
        if "refs" in front:
            front["refs"] = to_str_list(front["refs"], f"{rel} refs", notes)
        if "counterexamples_id" in front:
            front["counterexamples_id"] = to_int(front["counterexamples_id"], f"{rel} counterexamples_id", notes)
        if front.get("uid") != path.stem:
            notes.append(f"{rel}: uid {front.get('uid')!r} does not match the file name")
        props.append(record(front, PROPERTY_FIELDS, comments, "description", body))

    for d in sorted(p for p in (clone / "spaces").iterdir() if p.is_dir()):
        readme = d / "README.md"
        if not readme.is_file():
            notes.append(f"spaces/{d.name}: no README.md; directory skipped")
            continue
        front, comments, body, rel = read_file(readme, clone)
        for key in ("aliases", "refs"):
            if key in front:
                front[key] = to_str_list(front[key], f"{rel} {key}", notes)
        if "counterexamples_id" in front:
            front["counterexamples_id"] = to_int(front["counterexamples_id"], f"{rel} counterexamples_id", notes)
        if "ambiguous_construction" in front:
            front["ambiguous_construction"] = to_bool(
                front["ambiguous_construction"], f"{rel} ambiguous_construction", notes
            )
        if front.get("uid") != d.name:
            notes.append(f"{rel}: uid {front.get('uid')!r} does not match the directory name")
        spaces.append(record(front, SPACE_FIELDS, comments, "description", body))

        for path in sorted((d / "properties").glob("*.md")) if (d / "properties").is_dir() else []:
            tfront, tcomments, tbody, trel = read_file(path, clone)
            if "value" in tfront:
                tfront["value"] = to_bool(tfront["value"], f"{trel} value", notes)
            if "refs" in tfront:
                tfront["refs"] = to_str_list(tfront["refs"], f"{trel} refs", notes)
            if tfront.get("space") != d.name or tfront.get("property") != path.stem:
                notes.append(
                    f"{trel}: space/property {tfront.get('space')!r}/{tfront.get('property')!r} "
                    "do not match the path"
                )
            traits.append(record(tfront, TRAIT_FIELDS, tcomments, "proof", tbody))

    for path in sorted((clone / "theorems").glob("*.md")):
        front, comments, body, rel = read_file(path, clone)
        for key in ("if", "then"):
            if key in front:
                front[key] = to_formula(front[key], f"{rel} {key}", notes)
        if "refs" in front:
            front["refs"] = to_str_list(front["refs"], f"{rel} refs", notes)
        if front.get("uid") != path.stem:
            notes.append(f"{rel}: uid {front.get('uid')!r} does not match the file name")
        theorems.append(record(front, THEOREM_FIELDS, comments, "proof", body))

    def key(r):
        return str(r.get("uid", ""))

    props.sort(key=key)
    spaces.sort(key=key)
    theorems.sort(key=key)
    traits.sort(key=lambda r: (str(r.get("space", "")), str(r.get("property", ""))))
    return {"properties": props, "spaces": spaces, "theorems": theorems, "traits": traits}


# ---------------------------------------------------------------------------
# Writing


class _Dumper(yaml.SafeDumper):
    pass


def _str(dumper: yaml.SafeDumper, data: str):
    style = "|" if "\n" in data else None
    return dumper.represent_scalar("tag:yaml.org,2002:str", data, style=style)


_Dumper.add_representer(str, _str)

_CDumper: type | None
if hasattr(yaml, "CSafeDumper"):
    class _CDumperImpl(yaml.CSafeDumper):
        pass

    _CDumperImpl.add_representer(str, _str)
    _CDumper = _CDumperImpl
else:
    _CDumper = None


def _safe_for_cdumper(obj) -> bool:
    """True when libyaml's CSafeDumper emits byte-for-byte identical YAML to PyYAML's SafeDumper."""
    if isinstance(obj, str):
        if "\t" in obj or "\r" in obj:
            return False
        if "\n" in obj:
            if " \n" in obj or obj.endswith(" "):
                return False
            for ch in obj:
                o = ord(ch)
                if (o < 0x20 and ch != "\n") or (0x7F <= o <= 0x9F):
                    return False
            return True
        return len(obj) <= 75
    if isinstance(obj, dict):
        return all(isinstance(k, str) and _safe_for_cdumper(v) for k, v in obj.items())
    if isinstance(obj, list):
        return all(_safe_for_cdumper(v) for v in obj)
    return True


def dump(data, header: str) -> str:
    if _CDumper is not None and isinstance(data, list) and data:
        parts = [header]
        buf: list = []
        buf_c = True

        def flush() -> None:
            if not buf:
                return
            parts.append(
                yaml.dump(
                    buf,
                    Dumper=_CDumper if buf_c else _Dumper,
                    sort_keys=False,
                    allow_unicode=True,
                    default_flow_style=False,
                    width=100,
                )
            )
            buf.clear()

        for rec in data:
            c_ok = _safe_for_cdumper(rec)
            if c_ok != buf_c:
                flush()
                buf_c = c_ok
            buf.append(rec)
        flush()
        return "".join(parts)
    body = yaml.dump(
        data,
        Dumper=_Dumper,
        sort_keys=False,
        allow_unicode=True,
        default_flow_style=False,
        width=100,
    )
    return header + body


HEADERS = {
    "properties": "# pi-Base properties (properties/P*.md), one record per uid. GENERATED by\n"
    "# tools/import_pibase.py from the commit in snapshot.yaml: do not edit by hand.\n"
    "# Fields: uid, name, aliases?, refs?, extra?, front_matter_comments?, description.\n",
    "spaces": "# pi-Base spaces (spaces/S*/README.md), one record per uid. GENERATED by\n"
    "# tools/import_pibase.py from the commit in snapshot.yaml: do not edit by hand.\n"
    "# Fields: uid, name, aliases?, counterexamples_id?, ambiguous_construction?, refs?,\n"
    "# extra?, front_matter_comments?, description.\n",
    "theorems": "# pi-Base theorems (theorems/T*.md), one record per uid. GENERATED by\n"
    "# tools/import_pibase.py from the commit in snapshot.yaml: do not edit by hand.\n"
    "# Fields: uid, if, then, refs?, extra?, front_matter_comments?, proof.\n"
    "# Formulas: {and: [..]}, {or: [..]} or a single-key atom {<property uid>: true|false}.\n",
    "traits": "# pi-Base asserted traits (spaces/S*/properties/P*.md), one record per\n"
    "# (space, property). GENERATED by tools/import_pibase.py from the commit in\n"
    "# snapshot.yaml: do not edit by hand. Deduced traits are not stored upstream.\n"
    "# Fields: space, property, value, refs?, extra?, front_matter_comments?, proof.\n",
    "snapshot": "# Provenance of this pi-Base snapshot. GENERATED by tools/import_pibase.py.\n",
}


def git_commit(clone: Path) -> tuple[str, str]:
    env = dict(os.environ, GIT_TERMINAL_PROMPT="0")
    try:
        out = subprocess.run(
            [
                "git",
                "-c",
                "core.fsmonitor=false",
                "-c",
                "core.hooksPath=/dev/null",
                "-C",
                str(clone),
                "log",
                "-1",
                "--format=%H%n%cI",
            ],
            capture_output=True,
            text=True,
            check=True,
            env=env,
        ).stdout.split("\n")
    except (OSError, subprocess.CalledProcessError) as exc:
        raise ImportError_(f"cannot read the checked-out commit of {clone}: {exc}") from exc
    return out[0].strip(), out[1].strip()


def build(clone: Path, import_date: str) -> dict[str, str]:
    """Return {file name: content} for every generated file."""
    if not (clone / "properties").is_dir() or not (clone / "spaces").is_dir() or not (clone / "theorems").is_dir():
        raise ImportError_(f"{clone} does not look like a clone of {REPO_URL}")
    commit, commit_date = git_commit(clone)
    notes: list[str] = []
    data = convert(clone, notes)
    snapshot = {
        "repository": REPO_URL,
        "live_site": LIVE_SITE,
        "commit": commit,
        "commit_date": commit_date,
        "import_date": import_date,
        "importer": "tools/import_pibase.py",
        "licence": "CC-BY-4.0",
        "counts": {k: len(v) for k, v in data.items()},
        "import_notes": notes,
    }
    files = {"snapshot.yaml": dump(snapshot, HEADERS["snapshot"])}
    for kind, records in data.items():
        files[f"{kind}.yaml"] = dump(records, HEADERS[kind])
    for src, dest in COPIED_FILES.items():
        path = clone / src
        if not path.is_file():
            raise ImportError_(f"{clone}/{src} is missing")
        files[dest] = path.read_text(encoding="utf-8")
    return files


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--clone", type=Path, default=DEFAULT_CLONE, help="local clone of pi-base/data")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT, help="output directory (the source layer)")
    parser.add_argument("--import-date", default=None, help="ISO date to record (default: today, UTC)")
    parser.add_argument("--check", action="store_true", help="only verify that --out is up to date")
    args = parser.parse_args(argv)

    import_date = args.import_date or dt.datetime.now(dt.UTC).date().isoformat()
    try:
        files = build(args.clone, import_date)
    except ImportError_ as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2

    if args.check:
        stale = [n for n, c in files.items() if not (args.out / n).is_file() or (args.out / n).read_text(encoding="utf-8") != c]
        if stale:
            print(f"out of date: {', '.join(stale)}", file=sys.stderr)
            return 1
        print(f"{args.out} is up to date with {args.clone}")
        return 0

    args.out.mkdir(parents=True, exist_ok=True)
    for name, content in files.items():
        (args.out / name).write_text(content, encoding="utf-8")
    counts = yaml.safe_load(files["snapshot.yaml"])
    print(f"wrote {len(files)} files to {args.out}: {counts['counts']} at commit {counts['commit']}")
    if counts["import_notes"]:
        print(f"{len(counts['import_notes'])} import note(s); see snapshot.yaml", file=sys.stderr)
    return 0


if __name__ == "__main__":
    sys.exit(main())
