"""Shared expression and module lookup utilities for the content tools."""

from __future__ import annotations

import re
from contextlib import contextmanager
from pathlib import Path
from typing import Any

from .content import Content
from .mathlib_crosswalk import LEAN_DIR, _substitute_x

# Some ordinary operator laws are proved in the study that uses them.
HAND_WRITTEN_DIRS = ("Axioms", "Cardinals", "ForbiddenTriples", "Operators", "Slices", "Spaces", "Theorems")
ARG_VARS = ("X", "Y", "Z", "W")


#: by library directory: the hand-written directories that exist, every directory under them
#: with its modification time, and the modules listed then
_HW_MODULES_CACHE: dict[Path, tuple[tuple[bool, ...], tuple[tuple[str, int], ...], tuple[str, ...]]] = {}


#: inside :func:`one_module_listing`: the listing of each directory asked for so far
_HW_LISTED: dict[Path, tuple[str, ...]] | None = None


@contextmanager
def one_module_listing():
    """Within the block, the hand-written modules of a directory are listed once.

    Each call of :func:`hand_written_modules` otherwise walks the library to see whether a file
    was added or removed, and one compilation of the query data asks several times."""
    global _HW_LISTED
    if _HW_LISTED is not None:
        yield
        return
    _HW_LISTED = {}
    try:
        yield
    finally:
        _HW_LISTED = None


def hand_written_modules(lean_dir: Path = LEAN_DIR) -> list[str]:
    if _HW_LISTED is None:
        return _list_hand_written_modules(lean_dir)
    listed = _HW_LISTED.get(lean_dir)
    if listed is None:
        listed = _HW_LISTED[lean_dir] = tuple(_list_hand_written_modules(lean_dir))
    return list(listed)


def _list_hand_written_modules_tuple(lean_dir: Path) -> tuple[str, ...]:
    import os
    import time

    if _HW_LISTED is not None:
        listed = _HW_LISTED.get(lean_dir)
        if listed is not None:
            return listed
    root = lean_dir.resolve()
    if _HW_LISTED is not None:
        listed = _HW_LISTED.get(root)
        if listed is not None:
            _HW_LISTED[lean_dir] = listed
            return listed
    tbe = root / "TopologyByExample"
    bases = [tbe / d for d in HAND_WRITTEN_DIRS]
    present = tuple(os.path.isdir(base) for base in bases)
    cached = _HW_MODULES_CACHE.get(root)
    if cached is not None and cached[0] == present:
        # A file or a directory added or removed changes the modification time of the directory
        # it is in, and every directory there was is asked: no need to walk them when none has
        # changed.
        try:
            if all(os.stat(dirpath).st_mtime_ns == mtime for dirpath, mtime in cached[1]):
                if _HW_LISTED is not None:
                    _HW_LISTED[lean_dir] = _HW_LISTED[root] = cached[2]
                return cached[2]
        except OSError:
            pass
    # A directory can change twice within one filesystem timestamp tick. Only
    # cache a scan if every directory was already quiet when the scan began.
    # Otherwise the next scan must reread the names even if the times match.
    cache_before = time.time_ns() - 1_000_000_000
    dir_mtimes: list[tuple[str, int]] = []
    out = []
    for name, base, there in zip(HAND_WRITTEN_DIRS, bases, present):
        if not there:
            continue
        files: list[str] = []
        # (as os.walk does, top down with the directories in order, not through symbolic links)
        todo = [(str(base), f"TopologyByExample.{name}")]
        while todo:
            dirpath, prefix = todo.pop()
            # (the time is taken before the names are read: a file added meanwhile is seen the
            # next time)
            dir_mtimes.append((dirpath, os.stat(dirpath).st_mtime_ns))
            inner: list[tuple[str, str]] = []
            with os.scandir(dirpath) as entries:
                for entry in entries:
                    if entry.is_dir():
                        if not entry.is_symlink():
                            inner.append((entry.path, f"{prefix}.{entry.name}"))
                    elif entry.name.endswith(".lean"):
                        files.append(f"{prefix}.{entry.name[:-5]}")
            todo.extend(sorted(inner, reverse=True))
        files.sort()
        out.extend(files)
    res = tuple(out)
    if all(mtime < cache_before for _, mtime in dir_mtimes):
        _HW_MODULES_CACHE[root] = (present, tuple(dir_mtimes), res)
    else:
        _HW_MODULES_CACHE.pop(root, None)
    if _HW_LISTED is not None:
        _HW_LISTED[lean_dir] = _HW_LISTED[root] = res
    return res


def _list_hand_written_modules(lean_dir: Path) -> list[str]:
    return list(_list_hand_written_modules_tuple(lean_dir))


def kb_reference() -> bool:
    """Whether the query data and the site's data files are made by the Python reference
    implementations alone (``TBX_KB_REFERENCE=1``), not by the Rust kernels that reproduce them:
    the tests compare the two."""
    import os

    return os.environ.get("TBX_KB_REFERENCE") == "1"


#: the Rust-held index of each library asked for (:func:`native_index`), by its directory and
#: modules
_NATIVE_INDEXES: dict[tuple[Path, tuple[str, ...]], Any] = {}
#: fast-path cache keyed by (resolved root, id(cached_modules_tuple)) to skip hashing 1,500+ strings
_NATIVE_INDEXES_FAST: dict[tuple[Path, int], tuple[tuple[str, ...], Any]] = {}


def native_index(lean_dir: Path = LEAN_DIR) -> Any:
    """The index of the hand-written modules held by the Rust kernel (``_query.LeanIndex``:
    what :func:`_hand_written_index` tabulates, looked up without making Python tables), or
    None where the kernel is not available, a file cannot be read, or the reference
    implementation is asked for.

    For the repository's own library the scan of each module is kept in
    ``work/site-cache/lean-index.bin`` by the file's modification time and size (unless
    ``TBX_SITE_CACHE=0``), so that only new and changed files are read."""
    import os

    if kb_reference():
        return None
    root = lean_dir.resolve()
    modules = _list_hand_written_modules_tuple(lean_dir)
    fast_key = (root, id(modules))
    fast_hit = _NATIVE_INDEXES_FAST.get(fast_key)
    if fast_hit is not None and fast_hit[0] is modules:
        return fast_hit[1]
    key = (root, modules)
    index = _NATIVE_INDEXES.get(key)
    if index is None:
        cache = None
        if os.environ.get("TBX_SITE_CACHE", "1") != "0" and root == LEAN_DIR.resolve():
            cache = str(root.parent / "work" / "site-cache" / "lean-index.bin")
        try:
            from . import _query

            index = _query.LeanIndex(str(lean_dir), list(modules), cache)
        except Exception:  # noqa: BLE001 - the Python scan reads the library, or says why not
            return None
        if len(_NATIVE_INDEXES) >= 64:
            _NATIVE_INDEXES.clear()
            _NATIVE_INDEXES_FAST.clear()
        _NATIVE_INDEXES[key] = index
    _NATIVE_INDEXES_FAST[fast_key] = (modules, index)
    return index


_DECL_INDEX_CACHE: dict[tuple[Path, tuple[str, ...]], tuple[dict[str, set[str]], set[str], dict[str, set[str]], dict[str, set[str]]]] = {}
_DECL_SIGS_CACHE: dict[tuple[Path, tuple[str, ...]], dict[tuple[str, str], str]] = {}

_DECL_LINE_RE = re.compile(
    r"^(?:@\[.*?\]\s*)*(?:(?:public|private|protected|noncomputable|scoped|local|unsafe)\s+)*"
    r"(def|abbrev|theorem|lemma|structure|inductive|class|opaque)\s+([A-Za-z0-9_.']+)"
)
_INST_LINE_RE = re.compile(
    r"^(?:@\[.*?\]\s*)*(?:(?:public|private|protected|noncomputable|scoped|local)\s+)*"
    r"instance\b(.*)$"
)
_IMPORT_LINE_RE = re.compile(
    r"^(?:public )?(?:meta )?import(?: all)? (TopologyByExample\.[A-Za-z0-9_.]+)"
)
_TBE_REF_RE = re.compile(r"TopologyByExample(?:\.[A-Za-z0-9_']+)+")
_DOTTED_REF_RE = re.compile(r"\b[A-Za-z_][A-Za-z0-9_']*(?:\.[A-Za-z_][A-Za-z0-9_']+)+")


# What every pattern of :func:`_hand_written_index` starts with (a filter for the lines it reads).
_COMMAND_LEAD_RE = re.compile(
    r"@\[|(?:public|meta|import|namespace|noncomputable|section|end|private|protected|scoped|local|unsafe"
    r"|def|abbrev|theorem|lemma|structure|inductive|class|opaque|instance)\b"
)


def _qualified_name(ns: list[str], name: str) -> str:
    if name.startswith("_root_."):
        return name.removeprefix("_root_.")
    return ".".join([*ns, name])


def _hand_written_decl_sigs(lean_dir: Path = LEAN_DIR) -> dict[tuple[str, str], str]:
    """Return pre-indexed ``(module, full_decl) -> normalized signature`` for theorems/lemmas."""
    _hand_written_index(lean_dir)
    modules = tuple(hand_written_modules(lean_dir))
    return _DECL_SIGS_CACHE.get((lean_dir.resolve(), modules), {})


def _scan_hand_written(lean_dir: Path, modules: tuple[str, ...], key: tuple[Path, tuple[str, ...]],
                       ) -> tuple[dict[str, set[str]], dict[str, set[str]], set[str]]:
    """The declarations, imports and instance modules of :func:`_hand_written_index`, read
    from the files: by the Rust scanner where it is available, else by the patterns here."""
    decl_to_mods: dict[str, set[str]] = {}
    mod_imports: dict[str, set[str]] = {}
    has_instance: set[str] = set()
    try:
        from . import _query

        raw_decls, raw_imps, raw_inst, raw_sigs = _query.index_lean_modules(
            str(lean_dir), list(modules)
        )
        decl_to_mods = {k: set(v) for k, v in raw_decls}
        mod_imports = {k: set(v) for k, v in raw_imps}
        has_instance = set(raw_inst)
        _DECL_SIGS_CACHE[key] = {(m, d): sig for m, d, sig in raw_sigs}
    except Exception:
        for mod in modules:
            path = lean_dir.joinpath(*mod.split(".")).with_suffix(".lean")
            text = path.read_text(encoding="utf-8")
            imps: set[str] = set()
            stack: list[tuple[str, str | None]] = []
            for line in text.splitlines():
                s = line.strip()
                if not _COMMAND_LEAD_RE.match(s):
                    continue  # none of the patterns below can match (most lines: proofs)
                mi = _IMPORT_LINE_RE.match(s)
                if mi:
                    imps.add(mi.group(1))
                    continue
                m = re.match(r"^namespace\s+([A-Za-z0-9_.]+)", s)
                if m:
                    for seg in m.group(1).split("."):
                        stack.append(("ns", seg))
                    continue
                m = re.match(
                    r"^(?:(?:@\[[^\]]*\]\s+)*(?:public\s+|noncomputable\s+)*)section(?:\s+([A-Za-z0-9_.]+))?\s*$",
                    s,
                )
                if m:
                    stack.append(("sec", m.group(1)))
                    continue
                m = re.match(r"^end(?:\s+([A-Za-z0-9_.]+))?\s*$", s)
                if m and stack:
                    target_end = m.group(1)
                    if target_end is None:
                        stack.pop()
                    else:
                        segs = target_end.split(".")
                        for seg in reversed(segs):
                            while stack:
                                _, nm = stack.pop()
                                if nm == seg:
                                    break
                    continue
                ns = [nm for kind, nm in stack if kind == "ns" and nm is not None]
                md = _DECL_LINE_RE.match(s)
                if md:
                    name = md.group(2)
                    full = _qualified_name(ns, name)
                    decl_to_mods.setdefault(full, set()).add(mod)
                    continue
                minst = _INST_LINE_RE.match(s)
                if minst:
                    # Local instances never escape the module that declares them.
                    if "local" in s.split("instance", 1)[0].split():
                        continue
                    has_instance.add(mod)
                    rest = re.sub(r"^\(priority\s*:=\s*[^)]+\)\s*", "", minst.group(1).strip())
                    nm_m = re.match(r"^([A-Za-z_][A-Za-z0-9_.']*)\b", rest)
                    if nm_m and nm_m.group(1) not in ("where", "by"):
                        iname = nm_m.group(1)
                        full = _qualified_name(ns, iname)
                        decl_to_mods.setdefault(full, set()).add(mod)
            mod_imports[mod] = imps
    return decl_to_mods, mod_imports, has_instance


def _hand_written_index(lean_dir: Path = LEAN_DIR):
    """Index declared symbols and global instance modules across hand-written Lean files."""
    modules = tuple(hand_written_modules(lean_dir))
    key = (lean_dir.resolve(), modules)
    cached = _DECL_INDEX_CACHE.get(key)
    if cached is not None:
        return cached
    #: the companion modules of each space module, where the kernel's index gives them
    space_ext_instances: dict[str, set[str]] | None = None
    native = native_index(lean_dir)
    if native is not None:
        decl_to_mods, mod_imports, with_instance, sigs, space_ext_instances = native.tables()
        has_instance = set(with_instance)
        _DECL_SIGS_CACHE[key] = sigs
    else:
        decl_to_mods, mod_imports, has_instance = _scan_hand_written(lean_dir, modules, key)

    def imports_any_space(mod: str) -> bool:
        seen: set[str] = set()
        queue = list(mod_imports.get(mod, ()))
        while queue:
            cur = queue.pop()
            if cur in seen:
                continue
            seen.add(cur)
            if cur.startswith("TopologyByExample.Spaces."):
                return True
            queue.extend(mod_imports.get(cur, ()))
        return False

    # Core instance modules (in Axioms/Operators/Theorems) that do not depend on any Spaces.* file
    # are always safe to include for global/operator/Mathlib typeclass synthesis without coupling
    # generated files to unrelated space definitions.
    core_instance_mods = {
        mod for mod in has_instance
        if not mod.startswith(("TopologyByExample.Spaces.", "TopologyByExample.Cardinals."))
        and not imports_any_space(mod)
    }
    # Companion Spaces.* modules that define typeclass instances for spaces declared in
    # another Spaces.* module (e.g. Spaces.WheelAdditionalProperties -> Spaces.WheelWithoutHub)
    # without declaring their own TopologicalSpace: pull them in whenever the base space module
    # is selected so `lean: instance` checks always find the companion instances.
    scan_companions = space_ext_instances is None
    if space_ext_instances is None:
        space_ext_instances = {}
    for mod in has_instance if scan_companions else ():
        if mod.startswith("TopologyByExample.Spaces."):
            path = lean_dir.joinpath(*mod.split(".")).with_suffix(".lean")
            text = path.read_text(encoding="utf-8")
            if "instance " in text and "TopologicalSpace " not in re.sub(r"\[[^\]]*TopologicalSpace[^\]]*\]", "", text):
                # A companion may import an intermediate proof module rather
                # than the carrier directly (for example LambdaMetacompactness).
                # Follow only space imports, retaining a cycle guard.
                pending, seen = list(mod_imports.get(mod, ())), {mod}
                while pending:
                    imp = pending.pop()
                    if imp in seen or not imp.startswith("TopologyByExample.Spaces."):
                        continue
                    seen.add(imp)
                    space_ext_instances.setdefault(imp, set()).add(mod)
                    pending.extend(mod_imports.get(imp, ()))
    result = (decl_to_mods, core_instance_mods, mod_imports, space_ext_instances)
    _DECL_INDEX_CACHE[key] = result
    return result


def needed_hand_written_modules(
    text: str, lean_dir: Path = LEAN_DIR, *, extra_modules=(), include_core_instances: bool = True,
) -> list[str]:
    """Return a minimal deterministic subset of hand-written modules needed by ``text``.

    Resolves every ``TopologyByExample.*`` and dotted project identifier referenced in ``text``
    to its defining module, plus core non-space instance providers and companion space-instance
    modules so typeclass synthesis always succeeds without coupling the file to unrelated spaces.
    """
    modules = hand_written_modules(lean_dir)
    if not modules:
        return []
    decl_to_mods, core_instance_mods, _, space_ext_instances = _hand_written_index(lean_dir)
    selected: set[str] = (set(core_instance_mods) if include_core_instances else set()) | set(extra_modules)
    for ref in _TBE_REF_RE.findall(text):
        parts = ref.split(".")
        for k in range(len(parts), 1, -1):
            pref = ".".join(parts[:k])
            if pref in decl_to_mods:
                selected.update(decl_to_mods[pref])
                break
    for ref in _DOTTED_REF_RE.findall(text):
        if ref in decl_to_mods:
            selected.update(decl_to_mods[ref])
    # Pull in companion instance-provider modules for any selected Spaces.* module.
    for mod in list(selected):
        if mod in space_ext_instances:
            selected.update(space_ext_instances[mod])
    return [m for m in modules if m in selected]


def _expr(c: Content, prop: str, term: str) -> str:
    e = c.properties[prop].lean
    assert e is not None
    return _substitute_x(e, term)


def _lit(c: Content, prop: str, value: bool, term: str) -> str:
    e = _expr(c, prop, term)
    return e if value else f"¬({e})"


def required_axiom_name(lit: str) -> str:
    """Stable Lean hypothesis names, independent of construction traversal order."""
    sign = "neg" if lit.startswith("~") else "pos"
    # Hex escapes are injective even for identifiers containing underscores.
    name = "".join(ch if ch.isascii() and ch.isalnum() else f"_{ord(ch):x}_"
                   for ch in lit.lstrip("~"))
    return f"required_{sign}_{name}"


FAMILY_CLASS_RE = re.compile(r"^[A-Z][\w.]*( [\w.]+)+$")


def slice_lean_name(s) -> str:
    """The Lean namespace (and module basename) of a slice: its ``lean_name`` if given, else from
    the id (``s1`` -> ``S1``). Accepts a slice or a slice id."""
    if not isinstance(s, str):
        if s.lean_name:
            return s.lean_name
        s = s.id
    return "".join(part[:1].upper() + part[1:] for part in s.split("-"))


def slice_module_path(s, lean_dir: Path = LEAN_DIR) -> Path:
    return lean_dir / "TopologyByExample" / "Slices" / f"{slice_lean_name(s)}.lean"


def slice_clauses(c: Content, s) -> list[tuple[Any, list[int], int | None]]:
    """The slice's ZFC basis in the Python algorithm's priority order (:func:`~.slices.study_clauses`:
    single implications and chains), as Horn clauses: (the clause, hypothesis indices in the
    clause's reading order :attr:`~.slices.StudyClause.order`, conclusion index or None for
    `false`). For one implication the hypotheses are in content order; for a chain, in order of
    first appearance along the chain."""
    from .slices import study_clauses

    idx = {p: i for i, p in enumerate(s.properties)}
    if study_clauses(c, s, zfc=False):
        raise ValueError(f"slice {s.id}: implications needing axioms are not supported in Lean yet")
    out = []
    for x in study_clauses(c, s):
        lits = dict(x.literals)
        concl = [p for p, v in lits.items() if not v]
        if len(concl) > 1:
            raise ValueError(f"slice {s.id}: {x.id} is not a Horn clause with positive literals")
        hyps = [idx[p] for p in x.order if lits[p]]
        out.append((x, hyps, idx[concl[0]] if concl else None))
    return out
