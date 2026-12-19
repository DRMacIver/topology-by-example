"""CLI: ``python -m topology_by_example.site build|serve``."""

from __future__ import annotations

import argparse
import functools
import http.server
import os
import sys
from pathlib import Path

from .. import REPO_ROOT
from ..content import CONTENT_DIR
from .build import DECIDE_LOOKUP_MAX, MATHJAX_CDN, SiteConfig, build_site
from .render import SiteError

DEFAULT_OUT = REPO_ROOT / "_site"


class _NoCacheHandler(http.server.SimpleHTTPRequestHandler):
    """Static files with caching off, so a rebuild shows on reload."""

    def end_headers(self) -> None:
        self.send_header("Cache-Control", "no-store")
        super().end_headers()


def main(argv: list[str] | None = None) -> int:
    ap = argparse.ArgumentParser(prog="python -m topology_by_example.site",
                                 description="Build or preview the static site generated from content/.")
    sub = ap.add_subparsers(dest="cmd", required=True)
    b = sub.add_parser("build", help="generate the site")
    b.add_argument("--out", type=Path, default=DEFAULT_OUT, help=f"output directory (default {DEFAULT_OUT.name}/)")
    b.add_argument("--content", type=Path, default=CONTENT_DIR)
    b.add_argument("--source-base-url", default=None,
                   help="URL prefix for links to repository files, e.g. https://github.com/OWNER/REPO/blob/main "
                        "(default: relative links into this checkout)")
    b.add_argument("--slice", default=None, help="slice featured on the front page (default: the first by id)")
    b.add_argument("--drafts", action="store_true",
                   help="also include material not yet verified in Lean, labelled, with a banner on every page "
                        "(local review only; never for publishing)")
    b.add_argument("--strict", action="store_true",
                   help="fail if any slice row or grid cell is not verified in Lean (expected or open)")
    b.add_argument("--decide-lookup-max", type=int, default=None, metavar="N",
                   help="studies of at most N properties embed every answer of the decide control; larger ones "
                        f"compute it in the browser (default {DECIDE_LOOKUP_MAX}; -1 computes it everywhere, for testing)")
    b.add_argument("--full-lean-pages", action="store_true",
                   help="present every Lean module in full (by default the large generated checks get a compact "
                        "page: the statements the site links to, an index and the exact source)")
    b.add_argument("--jobs", "-j", type=int, default=None, metavar="N",
                   help="processes rendering and checking the pages (default: $TBX_SITE_JOBS if set, else the "
                        "number of CPUs, at most 12; 1 renders in this process); the output is the same for any N")
    b.add_argument("--mathjax-cdn", action="store_true",
                   help="load MathJax (and its font) from jsDelivr instead of the copy vendored with the site")
    b.add_argument("--monographs-dir", type=Path, default=None, metavar="DIR",
                   help="directory of compiled monograph PDFs (<id>.pdf) to publish under monographs/ and link from the site")
    b.add_argument("--clean", action="store_true",
                   help="ignore the incremental site cache under work/site-cache/ and rebuild every page from scratch")
    s = sub.add_parser("serve", help="serve a built site locally (standard library http.server)")
    s.add_argument("--out", type=Path, default=DEFAULT_OUT)
    s.add_argument("--port", type=int, default=8000)
    s.add_argument("--build", action="store_true", help="build first")
    args = ap.parse_args(argv)

    if args.cmd == "build" or getattr(args, "build", False):
        config = SiteConfig(source_base_url=getattr(args, "source_base_url", None),
                            featured_slice=getattr(args, "slice", None),
                            drafts=getattr(args, "drafts", False), strict=getattr(args, "strict", False),
                            monographs_dir=getattr(args, "monographs_dir", None))
        if getattr(args, "decide_lookup_max", None) is not None:
            config.decide_lookup_max = args.decide_lookup_max
        config.full_lean_pages = getattr(args, "full_lean_pages", False)
        if getattr(args, "mathjax_cdn", False):
            config.mathjax = MATHJAX_CDN
        try:
            res = build_site(args.out, getattr(args, "content", CONTENT_DIR), config,
                             jobs=getattr(args, "jobs", None),
                             incremental=not getattr(args, "clean", False))
        except SiteError as exc:
            print(f"site build failed: {exc}", file=sys.stderr)
            return 1
        print(f"built {len(res.pages)} pages in {res.out}" + (" (DRAFTS: includes unformalised material)"
                                                                 if config.drafts else ""))
        print("\n".join(res.exclusion_lines()))
        if args.cmd == "build":
            return 0
    out = args.out.resolve()
    if not (out / "index.html").is_file():
        print(f"no site in {out}; run `build` first (or pass --build)", file=sys.stderr)
        return 1
    # Serve from the checkout when the site is inside it, so that the default relative links to
    # Lean sources resolve too; bound to 127.0.0.1 only.
    root, prefix = out, ""
    if out.is_relative_to(REPO_ROOT):
        root, prefix = REPO_ROOT, out.relative_to(REPO_ROOT).as_posix() + "/"
    handler = functools.partial(_NoCacheHandler, directory=str(root))
    with http.server.ThreadingHTTPServer(("127.0.0.1", args.port), handler) as httpd:
        print(f"serving {out} at http://127.0.0.1:{args.port}/{prefix}index.html (Ctrl-C to stop)")
        try:
            httpd.serve_forever()
        except KeyboardInterrupt:
            pass
    return 0


if __name__ == "__main__":
    code = main()
    # the build's model is a couple of gigabytes of small objects: leave without freeing them one by one
    sys.stdout.flush()
    sys.stderr.flush()
    os._exit(code)
