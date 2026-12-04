"""Fast, behaviour-preserving YAML loading.

``yaml.safe_load`` uses PyYAML's pure-Python parser. When PyYAML was built with libyaml, its C
parser (``CSafeLoader``) constructs the same safe objects several times faster. On invalid input
the document is parsed again with the pure-Python ``SafeLoader``, so errors (and their messages,
which some problem reports quote) are exactly those of ``yaml.safe_load``.
"""

from __future__ import annotations

from typing import Any

import yaml

_FAST_LOADER = getattr(yaml, "CSafeLoader", None)


def safe_load_yaml(stream: str | bytes) -> Any:
    """Load one YAML document as ``yaml.safe_load`` does, with the C parser when available."""
    if _FAST_LOADER is not None:
        try:
            return yaml.load(stream, Loader=_FAST_LOADER)
        except yaml.YAMLError:
            pass
    return yaml.load(stream, Loader=yaml.SafeLoader)
