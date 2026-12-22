"""What the site's model and its study pages make at once is what their references make: the
long lists of a study's page (``site/views_slice.py``; the loops of the templates, ``_macros.html``:
``sparse_study``, ``occurrence``, ``matrix``) and the links of the content's bodies
(``_query.content_links``; ``Renderer.content_links``)."""

import posixpath
import random

import pytest

from topology_by_example import _query

from test_sparse_studies import fixture
from topology_by_example.site import SiteConfig, build_site, views_slice


@pytest.mark.parametrize("drafts", [False, True])
def test_made_lists_are_the_templates(tmp_path, monkeypatch, drafts):
    root, _, _, _ = fixture(tmp_path, monkeypatch, conditional=True, allow_unresolved=True)
    built = build_site(tmp_path / "site", root, SiteConfig(drafts=drafts), with_sources=False, jobs=1)
    site = built.site
    pages = [(path, template, args) for path, template, args in site.page_specs() if template == "slice.html"]
    assert pages
    for path, template, args in pages:
        written = (built.out / path).read_text(encoding="utf-8")
        root_of_page = "../" * path.count("/")
        rid = args()["rid"]
        made = site.slice_made(rid, root_of_page)
        assert made is not None and made["occurring"] and made["matrix"]["rows"]
        assert made["conditional"] and made["unresolved"]
        assert site.render_html_jinja(path, template, **args()) == written
        # the reference: every list made by the loops of the templates
        monkeypatch.setattr(views_slice, "FAST", False)
        assert site.slice_made(rid, root_of_page) is None
        assert site.render_html_jinja(path, template, **args()) == written
        assert site.render_html(path, template, **args()) == written
        monkeypatch.setattr(views_slice, "FAST", True)


@pytest.mark.skipif(not hasattr(_query, "content_links"), reason="the extension has no content_links")
def test_native_links_are_the_renderers(tmp_path):
    """On random texts of the pieces links are made of, and on the fixture's bodies: the links
    the extension reads are those of ``Renderer.content_links``, for every body it does not
    leave to it."""
    from pathlib import Path

    from topology_by_example.content import load_content
    from topology_by_example.site.build import Site
    from topology_by_example.site.render import Renderer

    fixture = Path(__file__).parent / "fixtures" / "content"
    renderer = Renderer(fixture, fixture.parent, lambda *a: None, lambda *a: "")
    root = posixpath.normpath(str(renderer.content_root))
    bodies = [(text, str(path)) for text, path in Site._bodies(load_content(fixture))]
    source = next(path for text, path in bodies if "](" in text)
    rnd = random.Random(7)
    pieces = ["[", "]", "(", ")", "<", ">", " ", "\n", "\t", "!", '"', "'", "#", "a.md", "../", "./", "/", "x",
              "https:", "$", "$x$", "\\", "  ", "é", "\u00a0", "\x1c", ".", "//", ":", "b c", "..", "[x](y.md)",
              "](", "](", "    ", "`", "~~~", "]:"]
    bodies += [("".join(rnd.choice(pieces) for _ in range(rnd.randrange(1, 25))), source) for _ in range(3000)]
    found = _query.content_links([text for text, _ in bodies], [path for _, path in bodies], root, 2)
    read = 0
    for (text, path), links in zip(bodies, found):
        if links is None:
            continue
        read += 1
        assert links == renderer.content_links(text, Path(path)), text
    assert read > len(bodies) // 4 and any(found)
    # a file that is not there (or is a symbolic link) is left to the renderer
    assert _query.content_links(["[a](b.md)"], [str(tmp_path / "none.md")], root, 1) == [None]
