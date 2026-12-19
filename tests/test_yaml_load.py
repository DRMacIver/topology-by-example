"""safe_load_yaml gives exactly the value, or the error, of yaml.safe_load."""

import io
import random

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


def test_differential_fuzz():
    """Random small documents (as text and as UTF-8 bytes) load alike, or fail alike."""
    for document in _documents(20261204, 1000):
        for form in (document, document.encode("utf-8")):
            assert outcome(safe_load_yaml, form) == outcome(yaml.safe_load, form), form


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
    ("a: -1\nb: +7\nc: 0\nd: No\ne: nulls\nf: 2-manifold\ng: http://x/y\n1: one\ntrue: yes\n", "plain scalars"),
    ("- a\n- b: c\n- \"d\"\n- [e]\n", "a sequence as the document"),
    ("\n\n", "blank lines only"),
]
#: documents the parser must leave to PyYAML (each has something outside the subset)
NOT_SUBSET = [
    "a: 1.5", "a: 1e3", "a: 0x10", "a: 010", "a: 1_000", "a: 2001-01-01", "a: 1:30", "a: .inf", "<<: b", "a: =",
    "a: b\n  c", "a: b # c", "# c\na: b", "a: &x b", "a: *x", "a: !!str b", "a:\tb", "a: [b,\n  c]", "a b: c",
    "a: |+\n  x", "a: |2\n  x", "a: \"\\u00e9\"", "- - a", "a: {b: c: d}", "a: [b?]", "a: b \nc: d", "a: 'b\n  c'",
    "---\na: b", "a: b\n...", "a: >\n  x\n    y\n  z", "a: |\n\n  x", "a: \x85", "? a\n: b", "a: {b}", "a: [b, ]",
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


def _front_matters(step):
    from topology_by_example.content import CONTENT_DIR

    for path in sorted(CONTENT_DIR.rglob("*.md"))[::step]:
        text = path.read_text(encoding="utf-8")
        end = text.find("\n---\n", 3)
        if text.startswith("---\n") and end > 0:
            yield text[4:end]


_MUTATIONS = list(" \n:-,[]{}\"'#|>&*!%@?~.019abyesno_=<+\\$/") + ["\n  ", "\n- ", ": ", "  ", "null", "|-\n", ">\n"]


@needs_native
@pytest.mark.integration
def test_native_subset_agrees_on_real_front_matter_and_its_mutations():
    """Whatever the Rust parser reads, it reads as ``yaml.safe_load`` does: on a sample of the
    content's front matter (nearly all of which it reads) and on texts made from them by random
    edits (a good half of which are still in its subset, most of the rest being errors)."""
    native = yaml_load._NATIVE_SUBSET
    documents = list(_front_matters(60))
    read = 0
    for document in documents:
        value = native(document)
        if value is not NotImplemented:
            read += 1
            assert ("value", repr(value)) == outcome(yaml.safe_load, document), document
    assert read > 0.9 * len(documents) > 300
    rng = random.Random(20261219)
    read = 0
    for _ in range(1500):
        d = rng.choice(documents)[:600]
        for _ in range(rng.randint(1, 3)):
            i = rng.randrange(len(d) + 1)
            d = d[:i] + rng.choice(_MUTATIONS) + d[i:] if rng.random() < 0.6 else d[:i] + d[i + rng.randint(1, 3):]
        value = native(d)
        if value is not NotImplemented:
            read += 1
            assert ("value", repr(value)) == outcome(yaml.safe_load, d), d
    assert read > 300
