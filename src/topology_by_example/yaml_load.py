"""Fast YAML loading with the results and errors of ``yaml.safe_load``.

``yaml.safe_load`` uses PyYAML's pure-Python parser. When PyYAML was built with libyaml, its C
parser (``CSafeLoader``) constructs the same safe objects several times faster, but the two parsers
do not accept exactly the same language: libyaml accepts some documents that the pure-Python
parser rejects, and reads a few others differently. The divergences found (by the differential
test in ``tests/test_yaml_load.py``) all involve one of:

* a tab character (libyaml allows tabs as separating whitespace: ``a:\\t1``, ``a: b\\t# c``);
* U+FEFF, the byte order mark (PyYAML keeps one that follows a line break, libyaml drops it);
* ``!``, a tag (a bare ``!`` tag gives ``''`` in libyaml and ``None`` in PyYAML);
* a block scalar header followed directly by ``#`` (``|#``, ``>-#``: libyaml accepts it);
* ``?`` inside a flow collection (PyYAML ends a plain scalar there at ``?``, and always reads a
  ``?`` there as a key indicator; libyaml does neither unless it is followed by a blank).

A text containing a tab, U+FEFF or a block scalar header followed by ``#`` is parsed by the
pure-Python parser only. Otherwise libyaml parses it, and its result is kept unless the text
contains a ``!`` and libyaml's scan of it finds a tag, or the text contains a ``?`` that lies within
a flow collection as libyaml reads it. (The parsers read a text alike up to the first place where
they part, so if they part at a ``!`` or ``?``, libyaml reads a tag there or is inside a flow
collection there; a ``!`` or ``?`` within ordinary scalar text does not divert the text.) Any input
that is not ``str`` or ``bytes`` (a stream, read once) goes to ``yaml.safe_load``, and so do
``bytes`` that are not UTF-8 or start with a UTF-16 byte order mark. If libyaml raises anything,
the input is parsed again by the pure-Python parser, so every error (with its message, which some
problem reports quote) is exactly that of ``yaml.safe_load``. That every value is too rests on
the list of divergences above being complete, which the differential test checks on a few
thousand generated documents (and checked on several million when the list was drawn up).
"""

from __future__ import annotations

import re
from typing import Any

import yaml

_FAST_LOADER = getattr(yaml, "CSafeLoader", None)

try:
    from ._query import yaml_subset as _NATIVE_SUBSET
except ImportError:  # the extension is not built: PyYAML parses everything
    _NATIVE_SUBSET = None

try:
    from ._query import front_matter_tree as _NATIVE_TREE
except ImportError:  # the extension is not built, or is an older one: files are read one by one
    _NATIVE_TREE = None

try:
    from ._query import front_matter_tree_with_dirs as _NATIVE_TREE_DIRS
except ImportError:
    _NATIVE_TREE_DIRS = None

#: texts on which the C and pure-Python parsers are known to differ, whatever their structure
_DIVERGENT = re.compile(r"[\t\ufeff]|[|>][-+0-9]*#")

#: returned by :func:`_fast_load` when its result cannot be trusted
_UNSURE = object()


def _question_mark_in_flow(node: yaml.Node | None, text: str) -> bool:
    """Whether a ``?`` of ``text`` lies within a flow collection of libyaml's node graph ``node``.

    (Up to the first such ``?`` the two parsers read the text alike, so a ``?`` at which they part
    is inside a flow collection as libyaml reads it. Mark indexes count characters.)
    """
    stack, seen = [node], set()
    while stack:
        n = stack.pop()
        if n is None or id(n) in seen or isinstance(n, yaml.ScalarNode):
            continue
        seen.add(id(n))
        if n.flow_style:
            if "?" in text[n.start_mark.index : n.end_mark.index]:
                return True
        elif isinstance(n, yaml.MappingNode):
            for key, value in n.value:
                stack += (key, value)
        else:
            stack += n.value
    return False


def _has_tag(stream: str | bytes) -> bool:
    """Whether libyaml's scan of ``stream`` finds a tag."""
    scanner = _FAST_LOADER(stream)
    try:
        while scanner.check_token():
            if isinstance(scanner.get_token(), yaml.TagToken):
                return True
        return False
    finally:
        scanner.dispose()


def _fast_load(stream: str | bytes, text: str) -> Any:
    """The document loaded by libyaml, or :data:`_UNSURE` where it may differ from PyYAML."""
    if _DIVERGENT.search(text):
        return _UNSURE
    try:
        if "!" in text and _has_tag(stream):
            return _UNSURE
        loader = _FAST_LOADER(stream)
        try:
            node = loader.get_single_node()
            if "?" in text and _question_mark_in_flow(node, text):
                return _UNSURE
            return None if node is None else loader.construct_document(node)
        finally:
            loader.dispose()
    except Exception:  # noqa: BLE001 - the pure-Python parse raises the real error
        return _UNSURE


def safe_load_yaml(stream: Any) -> Any:
    """Load one YAML document; the value, or the error raised, is exactly that of ``yaml.safe_load``.

    A ``str`` or UTF-8 ``bytes`` input written in the plain subset of YAML that the Rust parser
    reads (``_query.yaml_subset``: block mappings and sequences of one-line scalars, one-line flow
    collections and evenly indented block scalars, which is nearly all front matter) is parsed by
    it; it declines any text with anything else in it. libyaml is used, when PyYAML has it, for
    the rest of the inputs free of the constructs on which it is known to differ (listed in the
    module docstring); everything else goes to ``yaml.safe_load``.
    """
    if (_FAST_LOADER is not None or _NATIVE_SUBSET is not None) and isinstance(stream, (str, bytes)):
        text = stream
        if isinstance(stream, bytes):
            try:
                text = None if stream.startswith((b"\xff\xfe", b"\xfe\xff")) else stream.decode("utf-8")
            except UnicodeDecodeError:
                text = None
        if text is not None:
            if _NATIVE_SUBSET is not None:
                result = _NATIVE_SUBSET(text)
                if result is not NotImplemented:
                    return result
            result = _fast_load(stream, text) if _FAST_LOADER is not None else _UNSURE
            if result is not _UNSURE:
                return result
    return yaml.safe_load(stream)


def front_matter_tree(root: Any) -> dict[str, tuple[dict, str]]:
    """The Markdown files under the directory ``root`` that need no care, read at once:
    ``{str(path): (front matter, body)}``, for each what ``content.split_front_matter`` gives for
    ``path.read_text(encoding="utf-8")``.

    The Rust reader (``_query.front_matter_tree``, ``tbe_kernels::frontmatter``) reads and
    parses the files in parallel. It leaves out every file that is not plainly one of the
    reference's good cases (not UTF-8, a carriage return, no ``---`` lines, a front matter
    outside the subset of ``_query.yaml_subset`` or not a mapping), and the caller reads a file
    that is not in the result as before, so the values and the errors are the reference's.
    Empty without the extension."""
    if _NATIVE_TREE is None or _NATIVE_SUBSET is None:
        return {}
    try:
        return _NATIVE_TREE(str(root))
    except (OSError, UnicodeError, ValueError):
        return {}


def front_matter_tree_with_dirs(
    root: Any,
) -> tuple[dict[str, tuple[dict, str]], dict[str, tuple[list[str], list[str]]], bool]:
    """Like :func:`front_matter_tree`, also returning per-directory ``(sorted_names, sorted_dirs)``
    and whether any symbolic link was seen under ``root``."""
    if _NATIVE_TREE_DIRS is None or _NATIVE_SUBSET is None:
        return front_matter_tree(root), {}, True
    try:
        return _NATIVE_TREE_DIRS(str(root))
    except (OSError, UnicodeError, ValueError):
        return {}, {}, True
