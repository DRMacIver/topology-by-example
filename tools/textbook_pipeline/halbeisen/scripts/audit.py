#!/usr/bin/env python3
"""Textual audit of the Halbeisen Lean tree (lean/Textbooks/Halbeisen.lean and lean/Textbooks/Halbeisen/**).

Ported from the Engelking formalization's scripts/audit.py and generalised. Checks:

  banned      unsound, kernel-bypassing or metaprogramming constructs (list in BANNED below);
              scanned on the raw text, comments included, so even a mention fails: reword it.
  sorry       count of `sorry` tokens outside `--` comments (fails unless --allow-sorry).
  reachable   every .lean file under the tree is imported, transitively, from the root
              lean/Textbooks/Halbeisen.lean (`lake build Halbeisen` builds only what the root reaches).
  case        no two files whose paths differ only in letter case (macOS is case-insensitive).
  freeze      with --base SHA: every declaration present under lean/Textbooks/Halbeisen at SHA still
              exists, anywhere in the tree, with the same statement (binder renames `h` -> `_h` and
              whitespace ignored). Theorems/lemmas/instances: the signature up to `:=`/`where`.
              def/abbrev/structure/class/inductive/opaque: the whole block (body, fields,
              constructors), up to the next blank line or column-0 line.
              Logged, reviewed changes (Unproved conversions, rewired dependents, statement corrections)
              are listed in the allow-list --allow (default work/halbeisen/status/freeze-allow.tsv):
              tab-separated `name<TAB>reason[<TAB>statement-now]`, `#` comments allowed. A listed change
              is reported separately and does not fail; the optional third column pins the accepted new
              statement exactly as the audit prints it after `now:` (`-` for a removal), so a later
              further change is caught again. `--propose-allow` prints ready-made lines (reason TODO).

Usage: audit.py [--allow-sorry] [--base SHA] [--root DIR]
       audit.py --banned-only FILE...   (banned-construct scan of the given files only; exit 1 on a hit)
  --root DIR   the lean/Textbooks directory (default: found from this script's location)
Exit status: 0 if every check passes, 1 otherwise. Output: one `== <check>: <count>` header per check,
followed by indented offending items; last line `AUDIT OK` or `AUDIT FAIL`.
"""
import argparse, collections, re, subprocess, sys
from pathlib import Path

DECL = re.compile(
    r"^(?:@\[[^\]\n]*\]\s*)?"
    r"((?:(?:private|protected|noncomputable|partial|nonrec|unsafe|public|scoped)\s+)*)"
    r"(theorem|lemma|def|abbrev|structure|class|inductive|instance|opaque|axiom)\s+"
    r"(.*?)(?=:=|\bwhere\b|\n\s*\||\n\s*\n|\Z)", re.M | re.S)
# Unsound or kernel-bypassing constructs, and metaprogramming that could add declarations without
# kernel checking. None of these belong in a translated textbook proof.
BANNED = re.compile(
    r"^\s*(?:(?:private|protected|noncomputable|public)\s+)*axiom\b|native_decide|maxHeartbeats|\bsorryAx\b"
    r"|\bunsafe\b|implemented_by|@\[extern|\bextern\b|ofReduceBool|ofReduceNat|Lean\.trustCompiler"
    r"|^\s*(?:@\[[^\]\n]*\]\s*)?(?:run_cmd|run_elab|run_meta|elab|elab_rules|macro|macro_rules|syntax"
    r"|declare_syntax_cat|initialize|builtin_initialize)\b"
    r"|addDecl|addAndCompile|debug\.skipKernelTC|set_option\s+debug\.|#eval",
    re.M)
BODY_KINDS = {"def", "abbrev", "structure", "class", "inductive", "opaque"}
IMPORT = re.compile(r"^\s*(?:(?:public|private)\s+)?(?:meta\s+)?import\s+(.*)$", re.M)
NS = re.compile(r"^\s*(namespace|section|end|noncomputable\s+section)\b[ \t]*([^\s-]*)", re.M)


def norm(sig):
    # Binder names don't affect a statement's meaning; an unused one renamed `h` -> `_h` is not a change.
    return re.sub(r"(?<![\w.])_(?=[^\W\d_]|\w*')", "", " ".join(sig.split()))


def comment_spans(text):
    """[start, end) spans of Lean comments: `--` to end of line and block comments `/- ... -/` (also `/--`
    and `/-!`), which nest. String literals (and the char literal '"') are skipped. Same as hb_common.py."""
    spans, i, n = [], 0, len(text)
    while i < n:
        c = text[i]
        if text.startswith("'\"'", i) or text.startswith("'\\\"'", i):
            i += 3 if text[i + 1] == '"' else 4
        elif c == '"':
            i += 1
            while i < n and text[i] != '"':
                i += 2 if text[i] == "\\" else 1
            i += 1
        elif text.startswith("--", i):
            j = text.find("\n", i)
            j = n if j < 0 else j
            spans.append((i, j))
            i = j
        elif text.startswith("/-", i):
            depth, j = 1, i + 2
            while j < n and depth:
                if text.startswith("/-", j):
                    depth, j = depth + 1, j + 2
                elif text.startswith("-/", j):
                    depth, j = depth - 1, j + 2
                else:
                    j += 1
            spans.append((i, j))
            i = j
        else:
            i += 1
    return spans


def mask_comments(text):
    """Comment characters replaced by spaces (newlines kept): offsets and line numbers are unchanged, and no
    comment or docstring prose can be parsed as a declaration, an import or a sorry."""
    out = list(text)
    for a, b in comment_spans(text):
        for k in range(a, b):
            if out[k] != "\n":
                out[k] = " "
    return "".join(out)


def strip_line_comments(text):
    return mask_comments(text)


def decls(text):
    """{qualified name: normalised signature}. Namespaces are tracked roughly (namespace/section/end).
    Comments and docstrings are masked first (on both sides of the freeze diff), so prose in a docstring
    that happens to start a line with `theorem` or `def` is never taken for a declaration."""
    text = mask_comments(text)
    events = [(m.start(), m.group(1).split()[-1], m.group(2)) for m in NS.finditer(text)]
    out = {}
    for m in DECL.finditer(text):
        stack = []
        for pos, kind, arg in events:
            if pos >= m.start():
                break
            if kind == "namespace":
                stack.append(arg)
            elif kind == "section":
                stack.append(None)
            elif kind == "end" and stack:
                stack.pop()
        prefix = ".".join(p for p in stack if p)
        kw, rest = m.group(2), m.group(3)
        parts = rest.split(None, 1)
        if kw == "instance" and (not parts or parts[0].startswith((":", "[", "(", "{", "⦃"))):
            name, sig = "instance " + norm(rest), rest          # anonymous instance: keyed by its type
        else:
            name, sig = (parts[0] if parts else ""), (parts[1] if len(parts) > 1 else "")
        if name.startswith("_root_."):
            q = name[len("_root_."):]
        else:
            q = f"{prefix}.{name}" if prefix and not name.startswith("instance ") else name
        if kw in BODY_KINDS:
            # definitions are frozen whole (body, fields, constructors): the block runs to the next
            # blank line or the next line starting in column 0
            end = re.compile(r"\n(?=\s*\n|\S)").search(text, m.end())
            block = text[m.start():end.start() if end else len(text)]
            sig = block.split(name, 1)[1] if name and name in block else block
        out[q] = norm(f"{m.group(1)}{kw} {sig}")
    return out


def banned_hits(label, text):
    """One message per banned construct, naming file, line and the offending word."""
    out = []
    for m in BANNED.finditer(text):
        line = text.count("\n", 0, m.start()) + 1
        out.append(f"{label}:{line}: banned word `{m.group(0).strip()}` (the scan includes comments and "
                   f"docstrings: remove the construct, or reword the comment so the word does not appear)")
    return out


def load_allow(path):
    """freeze-allow.tsv: name<TAB>reason[<TAB>statement-now]; '#' comments and blank lines ignored."""
    allow = {}
    if path and Path(path).exists():
        for n, raw in enumerate(Path(path).read_text().splitlines(), 1):
            if not raw.strip() or raw.lstrip().startswith("#"):
                continue
            cols = raw.split("\t")
            if len(cols) < 2 or not cols[1].strip():
                sys.exit(f"{path}:{n}: expected `name<TAB>reason[<TAB>statement-now]`")
            name = cols[0].strip()
            pinned = cols[2].strip() if len(cols) > 2 and cols[2].strip() else None
            allow[name] = (cols[1].strip(), pinned, n)
    return allow


def module_of(path, root):
    return ".".join(path.relative_to(root).with_suffix("").parts)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--allow-sorry", action="store_true")
    ap.add_argument("--base")
    ap.add_argument("--root", default=str(Path(__file__).resolve().parent.parent.parent.parent / "lean/Textbooks"))
    ap.add_argument("--allow", default=str(Path(__file__).resolve().parent.parent / "status/freeze-allow.tsv"),
                    help="allow-list of logged statement changes (default work/halbeisen/status/freeze-allow.tsv)")
    ap.add_argument("--propose-allow", action="store_true",
                    help="with --base: print allow-list lines (reason TODO) for every unlisted change, then exit")
    ap.add_argument("--banned-only", metavar="FILE", nargs="+",
                    help="only scan the given files for banned constructs (used by check.sh)")
    a = ap.parse_args()
    if a.banned_only:
        hits = []
        for f in a.banned_only:
            hits += banned_hits(f, Path(f).read_text(errors="replace"))
        print("\n".join(hits)) if hits else None
        sys.exit(1 if hits else 0)
    if a.propose_allow:
        if not a.base:
            sys.exit("--propose-allow needs --base SHA")
        import io
        sys.stdout = io.StringIO()   # only the proposals are printed
    root = Path(a.root).resolve()
    top = root / "Halbeisen.lean"
    files = sorted([top] if top.exists() else []) + sorted((root / "Halbeisen").rglob("*.lean"))
    texts = {f: f.read_text(errors="replace") for f in files}
    failed = False

    def report(title, items, fatal=True):
        nonlocal failed
        print(f"== {title}: {len(items)}")
        for it in items:
            print("   ", it)
        if items and fatal:
            failed = True

    # banned constructs
    banned = []
    for f, t in texts.items():
        banned += banned_hits(str(f.relative_to(root)), t)
    report("banned constructs", banned)

    # sorry: in code (a real placeholder proof) and, separately, the word in comments/docstrings (banned
    # everywhere: a proved file must not describe itself as having a placeholder proof). Both are fatal
    # unless --allow-sorry (the statement stage).
    sorries, comment_sorries = collections.Counter(), []
    for f, t in texts.items():
        rel_f = str(f.relative_to(root))
        k = len(re.findall(r"\bsorry\b", mask_comments(t)))
        if k:
            sorries[rel_f] = k
        for s0, s1 in comment_spans(t):
            for m in re.finditer(r"\bsorry\b", t[s0:s1]):
                line = t.count("\n", 0, s0 + m.start()) + 1
                comment_sorries.append(f"{rel_f}:{line}: the word `sorry` in a comment/docstring (banned "
                                       f"everywhere, comments included: reword the comment)")
    print(f"== files with sorry: {len(sorries)} ({sum(sorries.values())} sorries in code)")
    for f, k in sorted(sorries.items()):
        print("   ", f, k)
    print(f"== `sorry` in comments/docstrings: {len(comment_sorries)}")
    for it in comment_sorries:
        print("   ", it)
    if (sorries or comment_sorries) and not a.allow_sorry:
        failed = True

    # reachability from the root
    mods = {module_of(f, root): f for f in files}
    seen, todo = set(), ["Halbeisen"] if top.exists() else []
    while todo:
        m = todo.pop()
        if m in seen or m not in mods:
            continue
        seen.add(m)
        for line in IMPORT.findall(strip_line_comments(texts[mods[m]])):
            todo += [w for w in line.split() if w == "Halbeisen" or w.startswith("Halbeisen.")]
    missing_root = [] if top.exists() else ["lean/Textbooks/Halbeisen.lean does not exist"]
    report("files not reachable from the root Halbeisen.lean",
           missing_root + [str(f.relative_to(root)) for m, f in sorted(mods.items()) if m not in seen])

    # case collisions
    lower = collections.defaultdict(list)
    for f in files:
        lower[str(f.relative_to(root)).lower()].append(str(f.relative_to(root)))
    report("paths differing only in case", [" vs ".join(v) for v in lower.values() if len(v) > 1])

    # statement freeze
    if a.base:
        repo = Path(subprocess.run(["git", "-C", str(root), "rev-parse", "--show-toplevel"],
                                   capture_output=True, text=True, check=True).stdout.strip())
        rel = root.relative_to(repo)
        listed = subprocess.run(["git", "-C", str(repo), "ls-tree", "-r", "--name-only", a.base, "--",
                                 f"{rel}/Halbeisen.lean", f"{rel}/Halbeisen"],
                                capture_output=True, text=True, check=True).stdout.split()
        changed, removed, allowed, proposals = [], [], [], []
        allow = load_allow(a.allow)
        used = set()

        def lookup(name):
            for k in (name, name[len("Halbeisen."):] if name.startswith("Halbeisen.") else "Halbeisen." + name):
                if k in allow:
                    return k
            return None

        def classify(p, name, now_sig, msg, bucket):
            k = lookup(name)
            if k is not None:
                reason, pinned, line = allow[k]
                if pinned is None or pinned == (now_sig or "-"):
                    used.add(k)
                    allowed.append(f"{msg}\n        allowed ({Path(a.allow).name}:{line}): {reason}")
                    return
                msg += (f"\n        NOT allowed: {Path(a.allow).name}:{line} pins a different statement:"
                        f"\n        pinned: {pinned}")
            bucket.append(msg)
            proposals.append(f"{name}\tTODO reason (see DECISIONS-LOG.md)\t{now_sig or '-'}")
        now_all = {}
        for f, t in texts.items():
            for k, v in decls(t).items():
                if v.startswith("private "):
                    continue    # file-local helpers never stand in for a frozen (public) declaration
                now_all.setdefault(k, (f, v))
        for p in listed:
            if not p.endswith(".lean"):
                continue
            old = subprocess.run(["git", "-C", str(repo), "show", f"{a.base}:{p}"],
                                 capture_output=True, text=True, check=True).stdout
            for name, sig in decls(old).items():
                # private declarations are file-local proof helpers, not frozen statements (two files may
                # each have a private helper of the same name); a public declaration turned private is
                # still reported, since its base signature is not private
                if sig.startswith("private "):
                    continue
                # a declaration may move between files: look it up across the whole tree
                if name not in now_all:
                    classify(p, name, None, f"{p}: {name}\n        was: {sig}", removed)
                elif now_all[name][1] != sig:
                    classify(p, name, now_all[name][1],
                             f"{p}: {name}\n        was: {sig}\n        now: {now_all[name][1]}", changed)
        if a.propose_allow:
            sys.stdout = sys.__stdout__
            print("\n".join(proposals)) if proposals else None
            sys.exit(0)
        print(f"== statement freeze against {a.base}: {len(listed)} files at base; "
              f"allow-list {a.allow} ({len(allow)} entries)")
        report("statements changed", changed)
        report("declarations removed/renamed", removed)
        report("logged changes accepted by the allow-list (not failures)", allowed, fatal=False)
        report("allow-list entries matching no change (stale? not failures)",
               [f"{k} (line {allow[k][2]})" for k in sorted(set(allow) - used)], fatal=False)

    print("AUDIT FAIL" if failed else "AUDIT OK")
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
