"""Registered certificate reading pages stay small and preserve proof links."""

from pathlib import Path
from types import SimpleNamespace
from urllib.parse import unquote, urlsplit

from jinja2 import Environment, FileSystemLoader, StrictUndefined, select_autoescape
from markupsafe import Markup
import pickle
import pytest

from topology_by_example.site import lean_pages
from topology_by_example.site.check import parse_page


MODULE = "TopologyByExample.Slices.Certificate.AllWitnessRows"
MODULE_PATH = "TopologyByExample/Slices/Certificate/AllWitnessRows.lean"
NAMESPACE = "TopologyByExample.Slices.Certificate.Witnesses"
ENDPOINTS = {NAMESPACE + ".witness0", NAMESPACE + ".realises0", NAMESPACE + ".bounds"}


def source(internal_count=3, proof_lines=3):
    header = """/- Copyright: synthetic fixture. -/
module
public import Mathlib
/-!
# Generated test certificate

Endpoint statements and their exact proofs.
-/
@[expose] public section
namespace TopologyByExample.Slices.Certificate.Witnesses
open Set
variable (X : Type)
"""
    internals = "".join(
        f"/-- Internal calculation {i}. -/\n"
        f"theorem internal{i} : True := by\n"
        + "  -- INTERNAL_PROOF_BODY\n" * proof_lines + "  trivial\n\n"
        for i in range(internal_count)
    )
    return header + internals + """/-- The complete signed conjunction. -/
theorem witness0 : (True ∧ ¬False) ∧ (let n : Nat := 1; n = 1) := by
  -- ENDPOINT_PROOF_BODY
  simp

theorem realises0 : (fun i : Fin 3 ↦ i.val = 0) = (fun i ↦ i.val = 0) := by
  -- ENDPOINT_PROOF_BODY
  rfl

theorem bounds : (1 : Nat) ≤ 3 := by
  -- ENDPOINT_PROOF_BODY
  decide

theorem «<unsafe>&name» : True := by trivial
-- anonymous check
example : True := by trivial
end TopologyByExample.Slices.Certificate.Witnesses
"""


class TemplateSite:
    """Exercise the actual template/highlighter without building unrelated pages."""

    config = SimpleNamespace(title="Fixture", source_base_url=None)
    drafts = False
    nav_groups = []
    decl_uses = {}
    fragment = staticmethod(lean_pages.fragment)

    def __init__(self):
        self.highlighted = []

    @staticmethod
    def lean_doc_plain(text):
        return text

    @staticmethod
    def lean_doc_inline(text, root):
        return Markup("{}").format(text)

    @staticmethod
    def lean_doc(text, root, namespace="", opens=(), top=False):
        return Markup("<p>{}</p>").format(text)

    @staticmethod
    def module_import(name, root):
        return Markup("{}").format(name)

    @staticmethod
    def decl_heading(module, decl, root):
        return Markup("<code>{}</code>").format(decl.name or decl.kind)

    @staticmethod
    def show_body_inline(decl):
        return decl.kind in ("def", "abbrev", "opaque") and (decl.proof or "").count("\n") <= 3

    def lean_code(self, code, root, namespace, opens, self_href=None):
        self.highlighted.append(code)
        return lean_pages.highlight(code, lambda *args: None, namespace, opens, self_href)


def render(module):
    site = TemplateSite()
    templates = Path(lean_pages.__file__).with_name("templates")
    env = Environment(loader=FileSystemLoader(templates), undefined=StrictUndefined,
                      autoescape=select_autoescape(("html",)))
    root = "../" * len(Path(module.page).parent.parts)
    html = env.get_template("lean_module.html").render(module=module, site=site,
                                                      root=root, page_path=module.page)
    return html, site


def write_module(tmp_path, data):
    lean = tmp_path / "lean"
    path = lean / MODULE_PATH
    path.parent.mkdir(parents=True)
    path.write_bytes(data)
    return lean, path


def test_registered_summary_highlights_only_full_endpoint_statements(tmp_path):
    text = source(30, 100)
    module = lean_pages.parse_module(text, MODULE, "lean/" + MODULE_PATH,
                                     certificate_endpoints=ENDPOINTS)
    html, site = render(module)
    assert module.certificate_mode
    assert len(module.decls) == 35
    assert len(site.highlighted) == 3
    assert {d.name for d in module.endpoints} == ENDPOINTS
    assert "let n : Nat := 1; n = 1" in site.highlighted[0]
    assert "(fun i : Fin 3 ↦ i.val = 0) = (fun i ↦ i.val = 0)" in site.highlighted[1]
    assert "INTERNAL_PROOF_BODY" not in html
    assert "ENDPOINT_PROOF_BODY" not in html
    assert "lean-proof" not in html
    assert all(d.proof is None for d in module.decls)
    assert all(not d.statement and not d.doc for d in module.decls if d.name not in ENDPOINTS)
    assert len(html) < len(text) / 3


def test_all_anchors_and_source_lines_survive_summary_mode(tmp_path):
    text = source()
    full = lean_pages.parse_module(text, MODULE, "lean/" + MODULE_PATH)
    summary = lean_pages.parse_module(text, MODULE, "lean/" + MODULE_PATH,
                                      certificate_endpoints=ENDPOINTS)
    assert [(d.name, d.anchor, d.line) for d in summary.decls] == [
        (d.name, d.anchor, d.line) for d in full.decls]
    html, _ = render(summary)
    page = tmp_path / "module.html"
    page.write_text(html)
    parsed = parse_page(page)
    assert parsed.problems == []
    assert {d.anchor for d in summary.decls} <= parsed.ids
    for decl in summary.decls:
        assert f"<td>{decl.line}</td>" in html
        assert text.splitlines()[decl.line - 1].startswith(("theorem", "example"))
        if decl.name in ENDPOINTS:
            assert f'<section class="lean-decl" id="{decl.anchor}"' in html
    assert "«&lt;unsafe&gt;&amp;name»" in html
    assert "«<unsafe>&name»" not in html
    for href, _ in parsed.links:
        if href.startswith("#"):
            assert unquote(href[1:]) in parsed.ids


def test_raw_source_preserves_exact_bytes_and_works_without_source_base_url(tmp_path):
    data = source().replace("\n", "\r\n").removesuffix("\r\n").encode("utf-8")
    lean, path = write_module(tmp_path, data)
    modules = lean_pages.load_library(lean, tmp_path, certificates={MODULE_PATH: ENDPOINTS})
    assert modules[0].raw_bytes() == data
    html, _ = render(modules[0])
    out = tmp_path / "site"
    files = lean_pages.write_certificate_sources(modules, out)
    assert files == [out / "lean/Slices/Certificate/AllWitnessRows.lean"]
    assert files[0].read_bytes() == data
    page = out / modules[0].page
    page.write_text(html)
    parsed = parse_page(page)
    source_links = [href for href, _ in parsed.links if urlsplit(href).path.endswith(".lean")]
    assert len(source_links) >= 2
    assert "download exact source" in html and " download>" in html
    assert all((page.parent / urlsplit(href).path).resolve() == files[0].resolve()
               for href in source_links)
    assert all((page.parent / urlsplit(href).path).is_file() for href in source_links)
    # A later edit to the repository cannot change the downloadable snapshot: it is an error.
    path.write_bytes(b"different source after parsing")
    with pytest.raises(ValueError, match="changed while the site was being built"):
        lean_pages.write_certificate_sources(modules, tmp_path / "again")


def test_large_unregistered_modules_keep_normal_proof_presentation(tmp_path):
    text = source(1, 2000)
    lean, _ = write_module(tmp_path, text.encode())
    module = lean_pages.load_library(lean, tmp_path)[0]
    html, site = render(module)
    assert not module.certificate_mode and module.raw_page is None and module.raw_source is None
    assert "INTERNAL_PROOF_BODY" in html and "ENDPOINT_PROOF_BODY" in html
    assert '<details class="lean-proof">' in html
    assert any("INTERNAL_PROOF_BODY" in code for code in site.highlighted)
    assert lean_pages.write_certificate_sources([module], tmp_path / "site") == []


def test_tiny_registered_module_and_index_only_registration(tmp_path):
    text = "namespace Tiny\ntheorem result : True := by trivial\nend Tiny\n"
    module = lean_pages.parse_module(text, "TopologyByExample.Tiny", "Tiny.lean",
                                     certificate_endpoints=[])
    html, site = render(module)
    assert module.certificate_mode
    assert site.highlighted == []
    assert 'id="Tiny.result"' in html
    assert "<td>2</td>" in html


@pytest.mark.parametrize("registered", [
    "../TopologyByExample/X.lean", "/TopologyByExample/X.lean", "TopologyByExample/../X.lean",
    "TopologyByExample//X.lean", "Elsewhere/X.lean", "TopologyByExample/X.html",
])
def test_invalid_registered_paths_rejected(tmp_path, registered):
    lean, _ = write_module(tmp_path, source().encode())
    with pytest.raises(ValueError, match="invalid certificate module path"):
        lean_pages.load_library(lean, tmp_path, certificates={registered: []})


def test_missing_registered_module_or_endpoint_rejected(tmp_path):
    lean, _ = write_module(tmp_path, source().encode())
    with pytest.raises(ValueError, match="modules not found"):
        lean_pages.load_library(lean, tmp_path, certificates={"TopologyByExample/Missing.lean": []})
    with pytest.raises(ValueError, match="endpoints not found"):
        lean_pages.load_library(lean, tmp_path, certificates={MODULE_PATH: [NAMESPACE + ".missing"]})
    with pytest.raises(ValueError, match="must be explicit"):
        lean_pages.load_library(lean, tmp_path, certificates={MODULE_PATH: None})
    with pytest.raises(ValueError, match="collection"):
        lean_pages.load_library(lean, tmp_path, certificates={MODULE_PATH: NAMESPACE + ".witness0"})
    with pytest.raises(ValueError, match="no Lean library"):
        lean_pages.load_library(tmp_path / "missing", tmp_path, certificates={MODULE_PATH: []})


def test_registration_never_exposes_holding_directory(tmp_path):
    lean = tmp_path / "lean"
    path = lean / "TopologyByExample/Wip/Hidden.lean"
    path.parent.mkdir(parents=True)
    path.write_text("theorem hidden : True := by trivial\n")
    with pytest.raises(ValueError, match="modules not found"):
        lean_pages.load_library(lean, tmp_path, certificates={"TopologyByExample/Wip/Hidden.lean": []})


def test_raw_source_writer_rejects_output_symlink_escape(tmp_path):
    module = lean_pages.parse_module(source(), MODULE, MODULE_PATH, certificate_endpoints=ENDPOINTS)
    out, elsewhere = tmp_path / "site", tmp_path / "elsewhere"
    out.mkdir()
    elsewhere.mkdir()
    (out / "lean").symlink_to(elsewhere, target_is_directory=True)
    with pytest.raises(ValueError, match="escapes the site"):
        lean_pages.write_certificate_sources([module], out)
    assert list(elsewhere.iterdir()) == []


def test_chunk_boundaries_and_line_numbers_with_comments_strings_and_attributes():
    text = '''/- header
namespace NotACommand
-/
namespace Outer.Inner
/-!
theorem not_a_declaration : True
-/
/-- A docstring.
namespace NotAScope
-/
@[simp]
theorem endpoint : (let n : Nat := 1; n = 1) := by
  let text := "a string
theorem still_not_a_declaration"
  trivial

def pattern : Nat → Nat
| 0 => 0
| n + 1 => n

end Inner
theorem after : True := trivial
end Outer
'''
    module = lean_pages.parse_module(text, "TopologyByExample.Boundary", "Boundary.lean")
    assert [d.name for d in module.decls] == ["Outer.Inner.endpoint", "Outer.Inner.pattern", "Outer.after"]
    endpoint, pattern, after = module.decls
    assert endpoint.line == 12 and endpoint.statement.startswith("@[simp]\ntheorem")
    assert "let n : Nat := 1; n = 1" in endpoint.statement
    assert pattern.line == 17 and pattern.proof.startswith("| 0")
    assert after.line == 22


def test_endpoint_statements_are_not_truncated():
    proposition = " ∧ ".join(f"({i} = {i})" for i in range(2000))
    text = f"theorem completeStatement : {proposition} := by simp\n"
    module = lean_pages.parse_module(text, "TopologyByExample.Long", "Long.lean",
                                     certificate_endpoints=["completeStatement"])
    html, site = render(module)
    assert site.highlighted == [f"theorem completeStatement : {proposition}\n"]
    assert "1999" in html and "by simp" not in html


def test_unicode_line_separator_in_literal_does_not_shift_source_lines():
    text = 'def label := "one\u2028two"\ntheorem result : True := by trivial\n'
    module = lean_pages.parse_module(text, "TopologyByExample.Lines", "Lines.lean")
    assert [(d.name, d.line) for d in module.decls] == [("label", 1), ("result", 2)]


def test_certificate_indented_generator_preamble_keeps_namespace_and_first_declaration(tmp_path):
    text = '''module
public import Mathlib
/-!
Generated certificate.
-/
    open Set
    set_option maxRecDepth 20000
    @[expose] public section
    namespace Generated.Candidates
    def rowValue (i : Nat) : Nat := i
def candidates (i : Nat) : Nat := rowValue i
theorem endpoint : True := by
  let namespaceLike := "namespace FalseScope"
  have inner : True := by trivial
  exact inner
end Generated.Candidates
'''
    endpoints = {"Generated.Candidates.candidates", "Generated.Candidates.endpoint"}
    module = lean_pages.parse_module(text, MODULE, MODULE_PATH, certificate_endpoints=endpoints)
    assert [(d.name, d.line) for d in module.decls] == [
        ("Generated.Candidates.rowValue", 10), ("Generated.Candidates.candidates", 11),
        ("Generated.Candidates.endpoint", 12)]
    assert module.decls[1].opens == ("Set",)
    assert module.raw_source == text.encode()
    assert module.items[0].text == "Generated certificate."
    html, site = render(module)
    assert len(site.highlighted) == 2 and 'id="Generated.Candidates.rowValue"' in html
    assert "namespaceLike" not in html


def _mask_str(text):
    """The code mask as a string: ``c`` for code, ``.`` for comment or string."""
    return "".join("c" if b else "." for b in lean_pages._code_mask(text))


@pytest.mark.parametrize(("text", "expected"), [
    ("", ""),
    ("a -- b\nc", "cc....cc"),          # a line comment stops before its newline
    ("a -- b", "cc...."),               # ... or at the end of the text
    ("x /- a /- b -/ c -/ y", "cc" + "." * 17 + "cc"),  # block comments nest
    ("/-- doc -/x", "." * 10 + "c"),     # a docstring is a block comment
    ("/- open", "......."),              # an unterminated block comment runs to the end
    ("/-/ x -/y", "." * 8 + "c"),        # the "/" of "/-/" does not close the comment
    ("-/ a", "cccc"),                    # a stray closer outside a comment is code
    ("/- -- -/ z", "." * 8 + "cc"),      # a line-comment marker inside a block comment is inert
    ('-- "\nx"y"', "....cc..."),  # a quote in a line comment opens nothing
    ('a "s -- t" b', "cc" + "." * 8 + "cc"),  # comment markers inside a string are inert
    ('"a\\"b" c', "." * 6 + "cc"),       # a backslash escapes the next character
    ('"a\\\\" c', "." * 5 + "cc"),       # ... including a backslash
    ('"ab', "..."),                      # an unterminated string runs to the end
    ('"a\\', "..."),                     # ... even when it ends in a backslash
    ('"x\ny" z', "." * 5 + "cc"),        # strings run over line breaks
    ("'\"' a\"", "c" + "." * 5),         # character literals are not recognised: '"' opens a string
])
def test_code_mask_edge_cases(text, expected):
    assert _mask_str(text) == expected


def test_released_proofs_are_read_back_for_the_page_and_a_changed_file_is_an_error(tmp_path):
    lean, path = write_module(tmp_path, source(1, 5).encode())
    module = lean_pages.load_library(lean, tmp_path)[0]
    whole, _ = render(module)
    proved = [d for d in module.decls if d.proof and d.kind not in lean_pages.DEFINITION_KINDS]
    assert proved and module.raw_source is None
    module.release_proofs()
    assert all(d.proof is lean_pages.RELEASED for d in proved)
    assert pickle.loads(pickle.dumps(proved[0])).proof is lean_pages.RELEASED
    with module.proofs():
        assert render(module)[0] == whole
    assert all(d.proof is lean_pages.RELEASED for d in proved)
    path.write_bytes(path.read_bytes() + b"\n-- edited\n")
    with pytest.raises(ValueError, match="changed while the site was being built"):
        with module.proofs():
            pass
