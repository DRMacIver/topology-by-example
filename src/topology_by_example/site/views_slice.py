"""The long lists of a study's page (``slice.html``), made here instead of by template loops.

The page of a sparse study lists thousands of combinations, each an item of a few fixed parts
(the example, its values, its proof), and a table with a cell for every space and property. As
loops of the template each item costs a dozen questions of the renderer to the builder; here an
item is a string made of the same builder methods, and the template prints the finished lists
(``made`` of the macros ``sparse_study`` and ``matrix`` of ``_macros.html``, whose own loops
stay as the reference: with :data:`FAST` off the page is rendered by them, and
``tests/test_native_slice.py`` compares the two).
"""

from __future__ import annotations

from typing import TYPE_CHECKING, Any

from markupsafe import Markup, escape

if TYPE_CHECKING:
    from .build import Site

def _h(x: Any) -> Any:
    """What a template prints for ``x``: markup as it is, anything else escaped."""
    return x if type(x) is Markup else escape(x)


#: Whether the lists of a study's page are made here (:func:`made`); off, the template's loops
#: make them (the reference).
FAST = True


def occurrence(site: Site, sid: str, o: Any, root: str, sparse: bool, conditionals: dict) -> str:
    """An item of a list of the combinations that occur (the macro ``occurrence``)."""
    rv = o.rv
    row = escape(rv.row)
    out = [f'<li id="c-{escape(sid)}-{row}" data-combo="{row}">\n  <p class="example">']
    witness = o.kind == "witness"
    if witness or site.drafts:
        out.append(str(_h(site.expr_html(o.expression, root))))
        if rv.requires and not o.basic:
            axioms = ", ".join([str(_h(site.axiom_literal_html(a, root))) for a in rv.requires])
            out.append(f' <span class="req">(assuming {axioms})</span>')
    if not witness:
        out.append(f' {_h(site.mark_html("expected"))}{_h(site.awaiting_html(o.awaiting))}')
    out.append(f'</p>\n  <p class="combo-values">{_h(site.values_html(sid, rv.values))}</p>\n')
    if sparse and witness:
        out.append(f'    <p>{_h(site.see_lean("slice-witness", f"{sid}/{rv.row}", root, "Proof"))}</p>\n')
        for cd in conditionals.get(rv.row, ()):
            if cd.witness_kind == "witness":
                out.append(f"      <p>{_h(site.conditional_html(cd, root))}</p>\n")
    out.append("</li>\n")
    return "".join(out)


def _decided(site: Site, sid: str, rows: list, root: str, prefix: str, combo: bool) -> Markup:
    """The items of a list of combinations with what is decided of each (``sparse_study``)."""
    s = escape(sid)
    out = []
    for rv in rows:
        row = escape(rv.row)
        data = f' data-combo="{row}"' if combo else ""
        html = site.sparse_decision(sid, rv, root)["html"]
        out.append(f'<li id="{prefix}-{s}-{row}"{data}>{_h(site.values_html(sid, rv.values))}<p>{html}</p></li>')
    return Markup("".join(out))


def matrix(site: Site, spaces: list[str], props: list[str], root: str) -> dict[str, Any]:
    """What the macro ``matrix`` shows of these spaces and properties: whether a value is
    unknown, whether one is not verified, and the rows of the table."""
    from .build import EXPECTED_MARK

    cell_of = site.cell.get
    any_open = any_expected = False
    cells = {}
    for sid in spaces:
        for p in props:
            cell = cells[sid, p] = cell_of((sid, p))
            if cell is None or cell.value == "unknown":
                any_open = True
            elif cell.status != "lean":
                any_expected = True
    main = {p: site.c.properties[p].main for p in props}
    plain_p = {p: escape(site.plain("property", p)) for p in props}
    anchor_p = {p: escape("p-" + p) for p in props}
    # (what is the same for every cell with a value, made once)
    words = {"unknown": "currently unknown", "independent": "independent of ZFC"}
    shown = {val: (escape(val), escape(words.get(val, val)), _h(site.value_html(val, compact=True)))
             for val in ("true", "false", "independent", "unknown")}
    expected_mark = (f'<span class="nv-mark" aria-hidden="true">{escape(EXPECTED_MARK)}</span>'
                     '<span class="sr-only"> (expected, not yet formalised)</span>')
    root_e = escape(root)
    out = []
    for kind, sid in site.grouped_rows(spaces):
        if kind == "family":
            out.append(f'    <tr class="family-row"><th scope="rowgroup" colspan="{len(props) + 1}">'
                       f'{_h(site.link("family", sid, root))}</th></tr>\n')
            continue
        member = ' class="member-row"' if site.is_member(sid) else ""
        out.append(f'    <tr{member}>\n      <th scope="row">{_h(site.link("space", sid, root))}</th>\n')
        plain_s = escape(site.plain("space", sid))
        # the address of a section of the space's page is its fragment after the same text
        # (``Site.href``): made once for the row, around a mark no id holds
        bare = None
        before, _, after = str(escape(site.href("space", sid, "\0"))).partition("\0")
        head = f"{root_e}{before}"
        for p in props:
            cell = cells[sid, p]
            val = cell.value if cell is not None else "unknown"
            if main[p] or (cell is not None and site.has_fact_anchor(sid, p)):
                href = f"{head}{anchor_p[p]}{after}"
            else:
                if bare is None:
                    bare = f'{root_e}{escape(site.href("space", sid, None))}'
                href = bare
            expected = val != "unknown" and cell.status != "lean"
            v_class, v_word, v_html = shown[val]
            out.append(
                f'      <td class="cell v-{v_class}"><a href="{href}" title="{plain_s} — {plain_p[p]}: '
                f'{v_word}{" (expected, not yet formalised)" if expected else ""}">'
                f'{v_html}{expected_mark if expected else ""}</a></td>\n')
        out.append("    </tr>\n")
    return {"open": any_open, "expected": any_expected, "rows": Markup("".join(out))}


def made(site: Site, sid: str, root: str) -> dict[str, Any] | None:
    """The lists of the page of the study ``sid`` at depth ``root``, for its template; None
    where the template's loops are to make them (a study that is not sparse, or :data:`FAST`
    off)."""
    s = site.c.slices[sid]
    if not FAST or not s.sparse:
        return None
    st = site.studies[sid]
    conditionals = st.sparse_conditionals
    return {
        "occurring": Markup("".join([occurrence(site, sid, o, root, True, conditionals) for o in st.occurring])),
        "independent": _decided(site, sid, st.independent, root, "i", False),
        "conditional": _decided(site, sid, site.sparse_conditional_rows(sid), root, "conditional", True),
        "refuted": _decided(site, sid, site.sparse_conditionally_refuted_rows(sid), root,
                            "conditional-refutation", True),
        "unresolved": _decided(site, sid, site.sparse_unresolved_rows(sid), root, "o", True),
        "matrix": matrix(site, site.slice_spaces(sid), s.properties, root),
    }
