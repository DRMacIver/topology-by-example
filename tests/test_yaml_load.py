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


@needs_libyaml
@pytest.mark.parametrize("document", DIVERGENT)
def test_libyaml_differs_here(document):
    """The inputs are genuine divergences: libyaml alone accepts them or gives another value."""
    assert outcome(yaml.safe_load, document) != outcome(
        lambda d: yaml.load(d, Loader=yaml.CSafeLoader), document)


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
    if hasattr(yaml, "CSafeLoader"):  # these take libyaml alone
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
    for document in _documents(20261204, 6000):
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
    calls = []
    real = yaml.safe_load
    monkeypatch.setattr(yaml, "safe_load", lambda s: calls.append(s) or real(s))
    assert safe_load_yaml("a: [1, 2]") == {"a": [1, 2]}
    assert calls == ["a: [1, 2]"]
    for document in DIVERGENT:
        assert outcome(safe_load_yaml, document) == outcome(real, document)
