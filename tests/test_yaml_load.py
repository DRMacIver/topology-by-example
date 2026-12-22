"""safe_load_yaml gives exactly the value, or the error, of yaml.safe_load."""

import io
import random
from pathlib import Path

import pytest
import yaml

from topology_by_example import yaml_load
from topology_by_example.yaml_load import safe_load_yaml

needs_libyaml = pytest.mark.skipif(not hasattr(yaml, "CSafeLoader"), reason="PyYAML built without libyaml")


def outcome(load, document):
    try:
        return ("value", repr(load(document)))
    except Exception as exc:  # noqa: BLE001
        return ("error", type(exc).__name__, str(exc))


#: inputs that libyaml alone reads (or reads differently), found by the differential test below
DIVERGENT = [
    "a:\t1",
    "name: Foo\tBar",
    "x: [a,\tb]",
    "a: b\t# c",
    "a: b\t",
    "!",
    "---\n!",
    "a: !",
    "\n\ufeffx: 1",
    "\r\ufeff",
    "|#",
    "a: >-#c",
    "[~?]",
    "{a: b?}",
    "[a?b]",
]


@pytest.mark.parametrize("document", DIVERGENT)
def test_divergent_inputs_behave_as_safe_load(document):
    assert outcome(safe_load_yaml, document) == outcome(yaml.safe_load, document)
    encoded = document.encode("utf-8")
    assert outcome(safe_load_yaml, encoded) == outcome(yaml.safe_load, encoded)


def test_tab_after_colon_is_an_error():
    with pytest.raises(yaml.scanner.ScannerError, match="found character '\\\\t'"):
        safe_load_yaml("name: Foo\nbar:\t1\n")


@pytest.mark.parametrize("document", [
    "a: 1\nb: [x, y]\n",
    "q: Is it? [no]\nr: '[a?]'\n",  # '?' outside any flow collection: libyaml is used
    "proof: |\n  ![image](x) and n!\n",  # '!' that is not a tag
    "",
])
def test_ordinary_documents(document, monkeypatch):
    expected = outcome(yaml.safe_load, document)
    if hasattr(yaml, "CSafeLoader"):  # these take libyaml alone (or the Rust parser)
        monkeypatch.setattr(yaml, "safe_load", None)
    assert outcome(safe_load_yaml, document) == expected


_ALPHABET = [
    "a", "b", "1", "x: ", "null", "~", "yes", "1:20", ".inf", " ", "  ", "\t", "\n", "\n  ",
    "\n- ", "\r\n", "\r", "\x85", "\u2028", "\ufeff", "é", "\U0001f600", "\x07", "!", "!!str ",
    "#", " #", "'", '"', '"\\t"', '"\\x"', "''", "[", "]", "{", "}", ":", ": ", ",", "-", "- ",
    "---", "...", "?", "? ", "|", ">", "|-", ">+", "|2", "&a ", "*a", "<<: ", "%YAML 1.1\n",
    "%", "@", "`", "\\",
]


def _documents(seed, count):
    rng = random.Random(seed)
    for _ in range(count):
        yield "".join(rng.choice(_ALPHABET) for _ in range(rng.randint(1, 14)))


def _run_differential_fuzz(*, max_workers: int = 4) -> None:
    docs = list(_documents(20261204, 1000))

    def _check_docs(chunk):
        for document in chunk:
            for form in (document, document.encode("utf-8")):
                assert outcome(safe_load_yaml, form) == outcome(yaml.safe_load, form), form
        return len(chunk)

    _fork_count(docs, _check_docs, max_workers=max_workers)


def test_differential_fuzz(_bg_yaml_heavy):
    """Random small documents (as text and as UTF-8 bytes) load alike, or fail alike."""
    if _bg_yaml_heavy is not None and "diff" in _bg_yaml_heavy:
        ok, err = _bg_yaml_heavy["diff"]
        if not ok:
            raise AssertionError(err)
        return
    _run_differential_fuzz()


def test_stream_is_read_once():
    class Once(io.StringIO):
        reads = 0

        def read(self, *args):
            self.reads += 1
            assert self.reads == 1 or self.tell() == len(self.getvalue())
            return super().read(*args)

    stream = Once("a: [1, 2]\nb: c\n")
    assert safe_load_yaml(stream) == {"a": [1, 2], "b": "c"}
    assert stream.tell() == len(stream.getvalue())


def test_without_libyaml(monkeypatch):
    monkeypatch.setattr(yaml_load, "_FAST_LOADER", None)
    monkeypatch.setattr(yaml_load, "_NATIVE_SUBSET", None)
    calls = []
    real = yaml.safe_load
    monkeypatch.setattr(yaml, "safe_load", lambda s: calls.append(s) or real(s))
    assert safe_load_yaml("a: [1, 2]") == {"a": [1, 2]}
    assert calls == ["a: [1, 2]"]
    for document in DIVERGENT:
        assert outcome(safe_load_yaml, document) == outcome(real, document)


# The Rust parser of the plain subset (``_query.yaml_subset``), which safe_load_yaml asks first.

needs_native = pytest.mark.skipif(yaml_load._NATIVE_SUBSET is None, reason="the extension is not built")

#: (document, the reason it is in the list)
SUBSET = [
    ("name: \"A: b\"\nprops: [t0, t1]\nrefs:\n  - {source: w, locator: \"19.2\", n: 3}\n  - link: a/b.md\n    on: yes\n",
     "the usual shapes"),
    ("a:\n- x\n- y: 1\n  z:\n  - [p, [q]]\nb: 'it''s'\nc:\nd: ~\n", "sequences at their key's indentation"),
    ("note: >-\n  one\n  two\n\n  three\nproof: |\n  x\n   y\n\n  z\nlast: |\n  kept", "block scalars"),
    ("a: \"\\u00e9\"\nb: >\n  x\n    y\n  z\nc: >-\n  foo\n    bar\n\n  baz\n", "unicode escapes and indented folded blocks"),
    ("a: 'b\n  c'\nd: 'hello ''world''\n  second\n\n  third'\n", "multiline single-quoted scalars"),
    ("a: b\n  c\nd: first\n  second\n\n  third\n", "multiline plain scalars"),
    ("a: -1\nb: +7\nc: 0\nd: No\ne: nulls\nf: 2-manifold\ng: http://x/y\n1: one\ntrue: yes\n", "plain scalars"),
    ("# header\na: 1.5\nb: 5977008163217153974820971479040\nid: 2026-11-29-bf209a8\nzb: 47.0176.01\nmr: 0478168\nc: \"b\n  c\"\nd: \"x\\\n  \\ y\"\n",
     "comments, floats, big ints, multiline double-quoted scalars"),
    ("- a\n- b: c\n- \"d\"\n- [e]\n", "a sequence as the document"),
    ("\n\n", "blank lines only"),
]
#: documents the parser must leave to PyYAML (each has something outside the subset)
NOT_SUBSET = [
    "a: 1.0e+3", "a: 0x10", "a: 010", "a: 1_000", "a: 2001-01-01", "a: 1:30", "a: .inf", "<<: b", "a: =",
    "a: b # c", "a: &x b", "a: *x", "a: !!str b", "a:\tb", "a: [b,\n  c]", "a b: c",
    "a: |+\n  x", "a: |2\n  x", "a: \"\\U000000e9\"", "- - a", "a: {b: c: d}", "a: [b?]", "a: b \nc: d",
    "---\na: b", "a: b\n...", "a: |\n\n  x", "a: \x85", "? a\n: b", "a: {b}", "a: [b, ]",
    "a: - b", "\"a\": b", "a:b",
]


@needs_native
@pytest.mark.parametrize("document", [d for d, _ in SUBSET])
def test_native_subset_reads_plain_documents(document, monkeypatch):
    expected = outcome(yaml.safe_load, document)
    monkeypatch.setattr(yaml, "safe_load", None)
    monkeypatch.setattr(yaml_load, "_FAST_LOADER", None)
    assert outcome(safe_load_yaml, document) == expected


@needs_native
@pytest.mark.parametrize("document", NOT_SUBSET)
def test_native_subset_declines_the_rest(document):
    assert yaml_load._NATIVE_SUBSET(document) is NotImplemented
    assert outcome(safe_load_yaml, document) == outcome(yaml.safe_load, document)


_CONTENT_MD_FILES: list[str] | None = None


def _content_md_files() -> list[str]:
    global _CONTENT_MD_FILES
    if _CONTENT_MD_FILES is None:
        import os
        from topology_by_example.content import CONTENT_DIR

        files = []
        for root, _, names in os.walk(CONTENT_DIR):
            for n in names:
                if n.endswith(".md"):
                    files.append(os.path.join(root, n))
        files.sort()
        _CONTENT_MD_FILES = files
    return _CONTENT_MD_FILES


def _front_matters(step):
    for path in _content_md_files()[::step]:
        text = Path(path).read_text(encoding="utf-8")
        end = text.find("\n---\n", 3)
        if text.startswith("---\n") and end > 0:
            yield text[4:end]


_MUTATIONS = list(" \n:-,[]{}\"'#|>&*!%@?~.019abyesno_=<+\\$/") + ["\n  ", "\n- ", ": ", "  ", "null", "|-\n", ">\n"]


def _fork_count(items: list, check_chunk, *, max_workers: int = 4) -> int:
    """Run stateless verification chunks across forked workers when running serially on POSIX."""
    import os

    n_workers = min(max_workers, os.process_cpu_count() or 1)
    if (
        n_workers <= 1
        or len(items) < n_workers * 8
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
    ):
        return check_chunk(items)
    chunks = [items[i::n_workers] for i in range(n_workers)]
    children: list[tuple[int, int]] = []
    for chunk in chunks:
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            import gc
            gc.disable()
            os.close(r_fd)
            try:
                n = check_chunk(chunk)
                os.write(w_fd, f"OK:{n}".encode("ascii"))
                os.close(w_fd)
                os._exit(0)
            except BaseException as exc:
                os.write(w_fd, f"ERR:{type(exc).__name__}: {exc}".encode("utf-8", errors="replace"))
                os.close(w_fd)
                os._exit(1)
        os.close(w_fd)
        children.append((pid, r_fd))
    total = 0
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
            total += int(msg[3:])
    if errors:
        raise AssertionError("; ".join(errors))
    return total


def _run_native_subset_real_and_mutations(*, max_workers: int = 4) -> None:
    native = yaml_load._NATIVE_SUBSET
    documents = list(_front_matters(60))

    rng = random.Random(20261219)
    mutated = []
    for _ in range(1500):
        d = rng.choice(documents)[:600]
        for _ in range(rng.randint(1, 3)):
            i = rng.randrange(len(d) + 1)
            d = d[:i] + rng.choice(_MUTATIONS) + d[i:] if rng.random() < 0.6 else d[:i] + d[i + rng.randint(1, 3):]
        mutated.append(d)

    tagged = [(False, doc) for doc in documents] + [(True, doc) for doc in mutated]

    def _check_tagged(chunk):
        n_real = 0
        n_mut = 0
        for is_mut, document in chunk:
            value = native(document)
            if value is not NotImplemented:
                if is_mut:
                    n_mut += 1
                else:
                    n_real += 1
                assert ("value", repr(value)) == outcome(yaml.safe_load, document), document
        return (n_real << 20) | n_mut

    packed = _fork_count(tagged, _check_tagged, max_workers=max_workers)
    read_real = packed >> 20
    read_mut = packed & ((1 << 20) - 1)
    assert read_real > 0.9 * len(documents) > 300
    assert read_mut > 300


def _run_front_matter_tree_fuzz(tmp_path: Path, *, max_workers: int = 4) -> None:
    rng = random.Random(20261220)
    dirs = [tmp_path / f"d{k}" for k in range(7)]
    for d in dirs:
        d.mkdir(exist_ok=True)
    paths = []
    for i in range(1200):
        lines = [rng.choice(_FRONT_LINES) for _ in range(rng.randint(0, 4))]
        if rng.random() < 0.25:
            lines.insert(rng.randrange(len(lines) + 1), rng.choice(_ODD_LINES))
        text = (rng.choice(["---\n"] * 9 + ["", "--- \n", "\n---\n"]) + "".join(lines)
                + rng.choice(["---\n"] * 9 + ["", "---", "--\n"])
                + "".join(rng.choice(_BODY_PIECES) for _ in range(rng.randint(0, 6))))
        path = dirs[i % 7] / f"f{i}.md"
        path.write_bytes(text.encode("utf-8"))
        paths.append(path)
    tree = yaml_load.front_matter_tree(tmp_path)
    assert set(tree) <= {str(p) for p in paths}

    def _check_fuzz(chunk):
        t = e = 0
        for path in chunk:
            expected = _split_outcome(path)
            e += expected[0] == "error"
            key = str(path)
            if key in tree:
                t += 1
                assert expected == ("value", tree[key]), path.read_bytes()
        return (t << 20) | e

    packed = _fork_count(paths, _check_fuzz, max_workers=max_workers)
    taken = packed >> 20
    errors = packed & ((1 << 20) - 1)
    assert taken > 300 and errors > 100


def _run_front_matter_tree_content(*, max_workers: int = 4, files: list[str] | None = None,
                                   tree: dict | None = None) -> None:
    from topology_by_example.content import CONTENT_DIR, split_front_matter

    if tree is None:
        tree = yaml_load.front_matter_tree(CONTENT_DIR)
    if files is None:
        files = _content_md_files()
    assert set(tree) <= set(files)
    assert len(tree) > 0.95 * len(files) > 1000
    present = [path for path in files if path in tree]

    def _check_paths(chunk):
        for path in chunk:
            with open(path, encoding="utf-8") as fh:
                text = fh.read()
            assert tree[path] == split_front_matter(text), path
        return len(chunk)

    _fork_count(present, _check_paths, max_workers=max_workers)


@pytest.fixture(scope="module")
def _bg_yaml_heavy(request, tmp_path_factory):
    """Overlap `fuzz`, `subset` (and the `os.walk` file listing) with `front_matter_tree`,
    then verify all 35k files across all 4 workers so no cores sit idle."""
    import json as _json
    import os
    import traceback as _tb
    from topology_by_example.content import CONTENT_DIR

    names = {
        item.originalname
        for item in request.session.items
        if item.fspath.basename == "test_yaml_load.py"
    }
    wanted = (
        "test_native_subset_agrees_on_real_front_matter_and_its_mutations",
        "test_front_matter_tree_fuzz",
        "test_front_matter_tree_agrees_on_the_content",
    )
    if (
        yaml_load._NATIVE_SUBSET is None
        or yaml_load._NATIVE_TREE is None
        or not all(w in names for w in wanted)
        or not hasattr(os, "fork")
        or os.environ.get("PYTEST_XDIST_WORKER")
        or (os.process_cpu_count() or 1) < 3
    ):
        return None
    fuzz_dir = tmp_path_factory.mktemp("yaml_fuzz")
    # Combine the short `fuzz` (0.19s) and `diff` (0.07s) jobs into one worker so only 2 children
    # compete with Rust's parallel `front_matter_tree_with_dirs` on 4-vCPU runners.
    run_diff = "test_differential_fuzz" in names
    def _run_fuzz_and_diff():
        res = {}
        for k, fn in (
            [("fuzz", lambda: _run_front_matter_tree_fuzz(fuzz_dir, max_workers=1))]
            + ([("diff", lambda: _run_differential_fuzz(max_workers=1))] if run_diff else [])
        ):
            try:
                fn()
                res[k] = [True, ""]
            except BaseException:
                res[k] = [False, _tb.format_exc()]
        return res

    def _run_subset():
        try:
            _run_native_subset_real_and_mutations(max_workers=1)
            return {"subset": [True, ""]}
        except BaseException:
            return {"subset": [False, _tb.format_exc()]}

    children = []
    for fn in (_run_subset, _run_fuzz_and_diff):
        r_fd, w_fd = os.pipe()
        pid = os.fork()
        if pid == 0:
            import gc
            gc.disable()
            os.close(r_fd)
            payload = _json.dumps(fn()).encode("utf-8")
            view = memoryview(payload)
            while view:
                n = os.write(w_fd, view)
                view = view[n:]
            os.close(w_fd)
            os._exit(0)
        os.close(w_fd)
        children.append((pid, r_fd))

    # Build the Rust front_matter_tree (along with its directory listing so we avoid a second
    # serial `os.walk` on the parent) while `subset` and `fuzz+diff` run in parallel.
    tree = None
    files: list[str] | None = None
    content_err = ""
    try:
        tree, dirs, has_symlinks = yaml_load.front_matter_tree_with_dirs(CONTENT_DIR)
        if not has_symlinks and dirs:
            md_files: list[str] = []
            for dpath, (all_names, dir_names) in dirs.items():
                dir_set = set(dir_names) if dir_names else ()
                for n in all_names:
                    if n.endswith(".md") and n not in dir_set:
                        md_files.append(os.path.join(dpath, n))
            md_files.sort()
            files = md_files
    except BaseException:
        content_err = _tb.format_exc()
    if files is None and not content_err:
        files = _content_md_files()

    out: dict[str, tuple[bool, str]] = {}
    for pid, r_fd in children:
        parts = []
        while data := os.read(r_fd, 65536):
            parts.append(data)
        os.close(r_fd)
        _, status = os.waitpid(pid, 0)
        raw = b"".join(parts).decode("utf-8", errors="replace")
        try:
            for k, (ok, err) in _json.loads(raw).items():
                out[k] = (ok, err)
        except Exception:
            out.setdefault("subset", (False, raw or f"worker exited with status {status}"))
            out.setdefault("fuzz", (False, raw or f"worker exited with status {status}"))
            if run_diff:
                out.setdefault("diff", (False, raw or f"worker exited with status {status}"))

    # Now all 4 cores are free for the 35k-file split_front_matter comparison.
    if content_err:
        out["content"] = (False, content_err)
    else:
        try:
            _run_front_matter_tree_content(max_workers=4, files=files, tree=tree)
            out["content"] = (True, "")
        except BaseException:
            out["content"] = (False, _tb.format_exc())
    return out


@needs_native
@pytest.mark.integration
def test_native_subset_agrees_on_real_front_matter_and_its_mutations(_bg_yaml_heavy):
    """Whatever the Rust parser reads, it reads as ``yaml.safe_load`` does: on a sample of the
    content's front matter (nearly all of which it reads) and on texts made from them by random
    edits (a good half of which are still in its subset, most of the rest being errors)."""
    if _bg_yaml_heavy is not None:
        ok, err = _bg_yaml_heavy["subset"]
        if not ok:
            raise AssertionError(err)
        return
    _run_native_subset_real_and_mutations()


# ---------------------------------------------------------------------------
# front_matter_tree: the files of a tree read at once, as split_front_matter reads each

needs_tree = pytest.mark.skipif(yaml_load._NATIVE_TREE is None or yaml_load._NATIVE_SUBSET is None,
                                reason="the extension is not built")


def _split_outcome(path):
    from topology_by_example.content import split_front_matter

    try:
        return ("value", split_front_matter(path.read_text(encoding="utf-8")))
    except Exception as exc:  # noqa: BLE001
        return ("error", type(exc).__name__, str(exc))


#: files the tree reader must take, and files it must leave to the reference
_PLAIN_FILES = {
    "plain.md": b"---\nname: A\nlist: [a, b]\n---\n\nBody.\n",
    "no-body.md": b"---\nname: A\n---\n",
    "rule-in-body.md": b"---\nname: A\n---\n---\nmore\n---\n",
    "spaces-around.md": "---\nname: A\n---\n\u3000\x1c\x1d\x1e\x1f \x0b\x0c\x85\u2028Body \u00e9\u2029\u205f\u202f\u1680\u2000\u200a\n".encode(),
    "not-spaces.md": "---\nname: A\n---\n\u200b\u180eBody\ufeff\u2060\x00\n".encode(),
    "sub/dir/deep.md": b"---\nvalue: true\nstatus: lean\n---\nDeep.\n",
    ".hidden.md": b"---\nname: H\n---\nHidden.\n",
}
_LEFT_FILES = {
    "empty.md": b"",
    "no-front.md": b"name: A\n",
    "bom.md": b"\xef\xbb\xbf---\nname: A\n---\nBody\n",
    "unclosed.md": b"---\nname: A\n",
    "unclosed-at-end.md": b"---\nname: A\n---",
    "crlf.md": b"---\r\nname: A\r\n---\r\nBody\r\n",
    "cr-in-body.md": b"---\nname: A\n---\nBody\rmore\n",
    "cr.md": b"---\rname: A\r---\rBody\r",
    "sequence.md": b"---\n- a\n---\nBody\n",
    "scalar.md": b"---\nword\n---\nBody\n",
    "empty-front.md": b"---\n---\nBody\n",
    "blank-front.md": b"---\n\n---\nBody\n",
    "bad-yaml.md": b"---\nname: [a\n---\nBody\n",
    "tab.md": b"---\nname:\t1\n---\nBody\n",
    "comment.md": b"---\nname: A # note\n---\nBody\n",
    "not-utf8.md": b"---\nname: A\n---\nBody \xff\n",
    "nul-front.md": b"---\nname: \"a\x00b\"\n---\nBody\n",
}


@needs_tree
def test_front_matter_tree_reads_plain_files_and_leaves_the_rest(tmp_path):
    for name, data in {**_PLAIN_FILES, **_LEFT_FILES}.items():
        path = tmp_path / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
    (tmp_path / "directory.md").mkdir()
    (tmp_path / "dangling.md").symlink_to(tmp_path / "nowhere.md")
    (tmp_path / "link.md").symlink_to(tmp_path / "plain.md")
    (tmp_path / "other.txt").write_bytes(_PLAIN_FILES["plain.md"])
    tree = yaml_load.front_matter_tree(tmp_path)
    assert set(tree) == {str(tmp_path / name) for name in [*_PLAIN_FILES, "link.md"]}
    for key, value in tree.items():
        assert _split_outcome(Path(key)) == ("value", value), key
    # the same through a root written otherwise
    assert yaml_load.front_matter_tree(str(tmp_path) + "/") == tree
    assert yaml_load.front_matter_tree(tmp_path / "missing") == {}


_FRONT_LINES = ["name: A\n", "a: 1\n", "b: [x, y]\n", "k: |\n  x\n", "c: 'q'\n", "d:\n  - e\n  - f: g\n", "h: {i: j}\n"]
_ODD_LINES = ["- a\n", "x:\ty\n", "# c\n", "text\n", "\n", "name: B\n", "l: \"m\rn\"\n", "o: !!str p\n", "---\n", "\ufeffq: r\n"]
_BODY_PIECES = ["Body.", "\n", " ", "\n---\n", "---", "\t", "\r\n", "\ufeff", "\u2028", "\x85", "\x1c", "\xa0", "\u3000",
                "\u200b", "\x00", "é", "name: A\n"]


@needs_tree
def test_front_matter_tree_fuzz(tmp_path, _bg_yaml_heavy):
    """Whatever file the tree reader takes, it reads as ``split_front_matter`` does, and it takes
    none that the reference rejects."""
    if _bg_yaml_heavy is not None:
        ok, err = _bg_yaml_heavy["fuzz"]
        if not ok:
            raise AssertionError(err)
        return
    _run_front_matter_tree_fuzz(tmp_path)


@needs_tree
@pytest.mark.integration
def test_front_matter_tree_agrees_on_the_content(_bg_yaml_heavy):
    if _bg_yaml_heavy is not None:
        ok, err = _bg_yaml_heavy["content"]
        if not ok:
            raise AssertionError(err)
        return
    _run_front_matter_tree_content()


@needs_tree
def test_the_tree_reader_strips_what_python_strips():
    from topology_by_example import _query

    expected = [c for c in range(0x110000) if (c < 0xD800 or c >= 0xE000) and chr(c).isspace()]
    if hasattr(_query, "python_spaces_all"):
        assert _query.python_spaces_all() == expected
    else:
        assert [c for c in range(0x110000) if (c < 0xD800 or c >= 0xE000) and _query.python_space(chr(c))] == expected


def test_front_matter_tree_without_the_extension(tmp_path, monkeypatch):
    (tmp_path / "a.md").write_bytes(_PLAIN_FILES["plain.md"])
    monkeypatch.setattr(yaml_load, "_NATIVE_TREE", None)
    assert yaml_load.front_matter_tree(tmp_path) == {}
    monkeypatch.undo()
    monkeypatch.setattr(yaml_load, "_NATIVE_SUBSET", None)
    assert yaml_load.front_matter_tree(tmp_path) == {}
