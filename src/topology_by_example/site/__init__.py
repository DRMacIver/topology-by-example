"""The published site: a static site generated from the canonical layer (``content/``).

* :mod:`.build` computes the views (grid, slice tables, derivations, source comparison, status
  roll-up) and renders the pages with the Jinja2 templates in ``templates/``;
* :mod:`.render` turns content bodies (Markdown + LaTeX) into HTML with MathML, rewriting links
  between content files into links between pages;
* :mod:`.lean_pages` parses the Lean library into declarations and highlights them, for its
  reading pages (the targets of every "See it in Lean" link);
* :mod:`.check` checks a built site (well-formed HTML, every internal link and anchor resolves).

Static assets (``static/style.css``, ``static/site.js``) are copied into the output. CLI::

    python -m topology_by_example.site build [--out DIR] [--source-base-url URL] [--slice ID]
    python -m topology_by_example.site serve [--out DIR] [--port N]
"""

from importlib import import_module
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from .build import BuildResult, SiteConfig, Sources, build_site, load_sources
    from .render import SiteError

__all__ = ["BuildResult", "SiteConfig", "SiteError", "Sources", "build_site", "load_sources"]


def __getattr__(name):
    # Proof filtering is also used by the standalone Lean generator. Importing
    # site.publish must not require the HTML renderer's optional dependencies.
    if name not in __all__:
        raise AttributeError(f"module {__name__!r} has no attribute {name!r}")
    module = import_module(".render" if name == "SiteError" else ".build", __name__)
    value = getattr(module, name)
    globals()[name] = value
    return value
