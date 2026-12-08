"""Lint for the prose bodies of ``content/``: flag material that does not belong in reader-facing
mathematics (rules and reasons: ``content/STYLE.md``).

Five categories:

* ``lean``: talk about Lean or Mathlib (the site presents the Lean itself, by a link from each
  page): the words Lean and Mathlib, ``TopologyByExample.`` names, code spans, "instance";
* ``internal``: the project's own machinery: slice ids and the word "slice", base/top spaces,
  rows as bit-strings, "the algorithm", "asserted", "derived" as a pipeline term, transfer
  theorems, crosswalks, the tooling;
* ``source``: inline citation (citations go in the record's ``references``): "the book",
  editions, author names from the bibliography, π-Base and its ids, "Example N", page numbers;
* ``style``: disclaimers attached to a property's definition ("No separation axiom is included",
  "is not assumed", "need not be", "we do not require"): a definition states what the property is
  and stops. These rules apply only to the ``## Definition`` section of ``properties/`` pages (the
  text before any other heading); another author's extra assumption goes in a positive terminology
  note under ``## Conventions``;
* ``math``: mathematics written outside TeX: a TeX-style subscript or superscript (``G_δ``,
  ``X^ℕ``, ``ω₁^ω``) or a formula in Unicode symbols (``𝔱 = ℵ₁``, ``ω₁ ≤ 𝔱``). These rules apply
  to the bodies and also to every front-matter string the site shows a reader (names, aliases,
  grammatical forms, axiom labels, reference notes, problem statements; :func:`display_strings`),
  since the site typesets inline TeX in all of them.

Display and inline maths (``$$…$$``, ``$…$``) and link targets are ignored; code spans are
reported once (``lean-code``) and then ignored by the other rules.

**Exemptions.** ``content/lint-exemptions.yaml`` (optional) is a list of
``{file: <path relative to content/>, rule: <rule id>, match: <the flagged text>, reason: <why>}``.
An exemption silences the findings of that rule in that file whose matched text equals ``match``
(all of them if ``match`` is omitted). Every exemption needs a reason, and one that silences
nothing is itself a problem (so the list cannot go stale).
"""

from __future__ import annotations

import re
from bisect import bisect_right
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable

import yaml

from .content import Content, ProblemLean, iter_records
from .yaml_load import safe_load_yaml

EXEMPTIONS_FILE = "lint-exemptions.yaml"
EXEMPTION_KEYS = frozenset({"file", "rule", "match", "reason"})


@dataclass(frozen=True)
class Rule:
    id: str
    category: str  # lean / internal / source / style
    pattern: re.Pattern
    why: str
    #: None: every body; "definition": only the definition section of a property page.
    scope: str | None = None
    #: Mandatory literal substrings (lowercase when the pattern is case-insensitive): if non-empty
    #: and none occurs in the text, ``pattern`` cannot match.
    hints: tuple[str, ...] = ()

    def could_match(self, text: str, lower: str | None = None) -> bool:
        if not self.hints:
            return True
        hay = (text.lower() if lower is None else lower) if (self.pattern.flags & re.IGNORECASE) else text
        return any(h in hay for h in self.hints)


def _r(id: str, category: str, pattern: str, why: str, flags: int = 0, scope: str | None = None,
       hints: tuple[str, ...] = ()) -> Rule:
    return Rule(id, category, re.compile(pattern, flags), why, scope, hints)


_I = re.IGNORECASE
_AUTHORS = r"Steen|Seebach|Engelking|Willard|Munkres|Kelley|Dugundji|Kunen|Clontz|Dabbs"
_TITLES = (r"Counterexamples in Topology|General Topology|Encyclopedia of General Topology|"
           r"Handbook of Set-Theoretic Topology")

_SUBSUP = r"[_^]"
#: A mathematical symbol written in Unicode (Greek, letterlike and mathematical alphanumeric
#: symbols, ℵ), with any Unicode subscript or superscript digits.
_SYMBOL = r"[\u0370-\u03ff\u2100-\u214f\U0001d400-\U0001d7ff][₀-₉⁰-⁹⁺⁻]*"

RULES: tuple[Rule, ...] = (
    # Lean and Mathlib
    _r("lean-code", "lean", r"`[^`\n]+`",
       "code span: prose has no code; write mathematics in LaTeX, and leave Lean to the site's Lean view",
       hints=("`",)),
    _r("lean-word", "lean", r"\b(?:Lean|Mathlib|mathlib)\b",
       "Lean/Mathlib talk: the site presents the Lean itself",
       hints=("Lean", "Mathlib", "mathlib")),
    _r("lean-name", "lean", r"\bTopologyByExample\.|\bCounterexamples\.[A-Z]",
       "Lean declaration name",
       hints=("TopologyByExample.", "Counterexamples.")),
    _r("lean-instance", "lean", r"(?<!\bfor )\binstances?\b(?!\s+of\b)",
       "'instance' (Lean's instance search); 'for instance' and 'an instance of' are fine", _I,
       hints=("instance",)),
    _r("lean-lexprod", "lean", r"×ₗ", "Lean notation for the lexicographic product",
       hints=("×ₗ",)),
    # internal framing
    _r("internal-slice-id", "internal", r"\bS[0-9]+\b", "slice id",
       hints=("S0", "S1", "S2", "S3", "S4", "S5", "S6", "S7", "S8", "S9")),
    _r("internal-slice", "internal", r"\bslices?\b", "'slice' is the project's term, not mathematics", _I,
       hints=("slice",)),
    _r("internal-base", "internal", r"\b(?:base|top) (?:spaces?|rows?|library)\b",
       "'base space'/'top space' are the project's terms", _I,
       hints=("base ", "top ")),
    _r("internal-row", "internal",
       r"\brows?\b\s*[`\"“']?[01]{2,}|(?<![\w.,])(?:0[01]{3,}|[01]{6,})(?![\w.,])",
       "a row as a bit-string", _I,
       hints=("row", "000", "001", "010", "011", "100", "101", "110", "111")),
    _r("internal-algorithm", "internal", r"\b(?:the|slice|our|this) algorithm\b",
       "'the algorithm' (the project's decision procedure)", _I,
       hints=("algorithm",)),
    _r("internal-asserted", "internal", r"\basserted\b|\bwe assert\b",
       "'asserted' as a pipeline term (which values are stored)", _I,
       hints=("assert",)),
    _r("internal-derived", "internal",
       r"\bderived values?\b|\((?:both |all )?derived\b|\bderived via\b|\b(?:is|are) derived\b",
       "'derived' as a pipeline term; say which theorem gives it, by link", _I,
       hints=("derived",)),
    _r("internal-machinery", "internal",
       r"\btransfer theorems?\b|\bcrosswalks?\b|\bcontent/|\.ya?ml\b|\b(?:the|content) tool(?:s|ing)\b|\bgenerated check\b",
       "project machinery", _I,
       hints=("transfer theorem", "crosswalk", "content/", ".yml", ".yaml", "tool", "generated check")),
    # inline citation
    _r("source-book", "source",
       r"\bthe book(?:'s)?\b|\bboth editions\b|\b(?:first|second) edition\b",
       "inline citation of the book: put it in the record's references", _I,
       hints=("the book", "both editions", "first edition", "second edition")),
    _r("source-author", "source", rf"\b(?:{_AUTHORS})\b|{_TITLES}",
       "inline citation (author or title): put it in the record's references",
       hints=("Steen", "Seebach", "Engelking", "Willard", "Munkres", "Kelley", "Dugundji", "Kunen",
              "Clontz", "Dabbs", "Counterexamples in Topology", "General Topology",
              "Handbook of Set-Theoretic Topology")),
    _r("source-pibase", "source", r"π-Base|\bpi-?Base\b|\b[PST][0-9]{6}\b",
       "inline citation of π-Base: put it in the record's references", _I),
    _r("source-example", "source", r"(?<!Topology by )\bExamples? [0-9]+",
       "a book example number: put it in the references", _I,
       hints=("example",)),
    _r("source-page", "source", r"\bpp?\. ?[0-9]+", "a page number: put it in the references",
       hints=("p.",)),
    # mathematics outside TeX (content/STYLE.md, "Mathematical typesetting")
    _r("math-pseudo-tex", "math", rf"(?:[^\W_]|[)\]}}]){_SUBSUP}(?:[^\W_]|[{{(\\])",
       "a subscript or superscript outside mathematics: write it in TeX ($G_\\delta$, $X^{\\mathbb{N}}$)",
       hints=("_", "^")),
    _r("math-unicode-formula", "math", rf"{_SYMBOL}\s*[=<>≤≥≠∈∉⊆⊂]\s*(?:{_SYMBOL}|[\w(])",
       "a formula in Unicode symbols outside mathematics: write it in TeX ($\\mathfrak{t} = \\aleph_1$)",
       hints=("=", "<", ">", "≤", "≥", "≠", "∈", "∉", "⊆", "⊂")),
    # disclaimers in a definition
    _r("style-disclaimer", "style",
       r"\bno\b[^.]{0,60}?\b(?:is|are)\s+(?:included|assumed|required|built\s+in)\b"
       r"|\b(?:is|are)\s+not\s+(?:assumed|required|included)\b|\bneed\s+not\s+be\b"
       r"|\bwe\s+do\s+not\s+(?:require|assume)\b|\bdoes\s+not\s+(?:include|require|assume)\b"
       r"|\bunlike\s+(?:some|other|many)\s+authors\b",
       "a disclaimer about what the definition does not assume: state the definition and stop; put "
       "another author's extra assumption in a positive terminology note under Conventions", _I,
       scope="definition"),
)
RULE_IDS = {r.id for r in RULES}


@dataclass(frozen=True)
class Finding:
    file: str  # relative to content/
    line: int
    rule: str
    category: str
    text: str
    why: str

    def __str__(self) -> str:
        return f"{self.file}:{self.line}: [{self.rule}] {self.text!r}: {self.why}"


_MASKS = (
    re.compile(r"\$\$.*?\$\$", re.DOTALL),  # display maths
    # inline maths, which may run over a line break but not a blank line (as the renderer reads it)
    re.compile(r"(?<!\\)\$(?:[^$\n]|\n(?!\s*\n))*?(?<!\\)\$"),
    re.compile(r"(?<=\])\([^)\s]*\)"),  # link targets
)
_CODE = re.compile(r"`[^`\n]+`")
_NEWLINE = re.compile("\n")


def _mask(text: str, pattern: re.Pattern) -> str:
    """Blank out matches (keeping newlines, so line numbers survive)."""
    return pattern.sub(lambda m: re.sub(r"[^\n]", " ", m.group(0)), text)


_LATER_HEADING = re.compile(r"^#{1,6} (?!Definition\b).*", re.MULTILINE)


def _definition_section(text: str, file: str) -> str | None:
    """The text of a property page's definition section (everything before the first heading
    other than "Definition", later text blanked), or None for other files."""
    if not file.replace("\\", "/").startswith("properties/"):
        return None
    m = _LATER_HEADING.search(text)
    return text if m is None else text[: m.start()] + re.sub(r"[^\n]", " ", text[m.start():])


MATH_RULES = tuple(r for r in RULES if r.category == "math")


def lint_body(body: str, file: str, rules: Iterable[Rule] = RULES) -> list[Finding]:
    if not body:
        return []
    text = body
    if "$$" in text:
        text = _mask(text, _MASKS[0])
    if "$" in text:
        text = _mask(text, _MASKS[1])
    if "](" in text:
        text = _mask(text, _MASKS[2])
    definition = _definition_section(text, file)
    line_starts: list[int] | None = None
    text_code = definition_code = None
    text_lower = text_code_lower = def_code_lower = None
    out = []
    for rule in rules:
        if rule.scope == "definition":
            if definition is None:
                continue
            if definition_code is None:
                definition_code = _mask(definition, _CODE) if "`" in definition else definition
            scan = definition_code
            if rule.hints and (rule.pattern.flags & re.IGNORECASE):
                if def_code_lower is None:
                    def_code_lower = scan.lower()
                if not rule.could_match(scan, def_code_lower):
                    continue
            elif rule.hints and not rule.could_match(scan):
                continue
        elif rule.id == "lean-code":
            scan = text
            if rule.hints and not rule.could_match(scan):
                continue
        else:
            if text_code is None:
                text_code = _mask(text, _CODE) if "`" in text else text
            scan = text_code
            if rule.hints and (rule.pattern.flags & re.IGNORECASE):
                if text_code_lower is None:
                    text_code_lower = scan.lower()
                if not rule.could_match(scan, text_code_lower):
                    continue
            elif rule.hints and not rule.could_match(scan):
                continue
        for m in rule.pattern.finditer(scan):
            if line_starts is None:
                line_starts = [nm.end() for nm in _NEWLINE.finditer(text)]
            line = bisect_right(line_starts, m.start()) + 1
            out.append(Finding(file, line, rule.id, rule.category, m.group(0), rule.why))
    return sorted(out, key=lambda f: (f.line, f.rule))


def load_exemptions(root: Path) -> tuple[list[dict], list[str]]:
    path = Path(root) / EXEMPTIONS_FILE
    if not path.is_file():
        return [], []
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    except yaml.YAMLError as exc:
        return [], [f"{EXEMPTIONS_FILE}: not valid YAML: {exc}"]
    problems, out = [], []
    if not isinstance(raw, list):
        return [], [f"{EXEMPTIONS_FILE}: must be a list"]
    for i, e in enumerate(raw):
        where = f"{EXEMPTIONS_FILE} entry {i}"
        if not isinstance(e, dict) or set(e) - EXEMPTION_KEYS:
            problems.append(f"{where}: must be {{file, rule, match?, reason}}")
            continue
        if not isinstance(e.get("file"), str) or e.get("rule") not in RULE_IDS:
            problems.append(f"{where}: needs a file and a known rule ({', '.join(sorted(RULE_IDS))})")
            continue
        if not isinstance(e.get("reason"), str) or not e["reason"].strip():
            problems.append(f"{where}: needs a reason")
            continue
        out.append(e)
    return out, problems


def _forms_strings(forms: Any) -> list[str]:
    if forms is None:
        return []
    return [x for x in (forms.adjective, forms.noun, forms.predicate, forms.negation, forms.plural,
                        forms.plural_negation, getattr(forms, "subject", None)) if isinstance(x, str)]


def display_strings(record: Any) -> list[str]:
    """The front-matter strings of a record that the site shows a reader, each of which may carry
    inline TeX: its name, aliases, grammatical forms and subject, an axiom's abbreviation, negation
    and consistency sentence, a problem's statements, settlement and literature note, and the notes
    of its references."""
    out: list[str] = []
    for key in ("name", "abbreviation", "negation", "consistency", "subject", "literature_search",
                "settled_by", "example", "phrase"):
        x = getattr(record, key, None)
        if isinstance(x, str):
            out.append(x)
    out += [a for a in getattr(record, "aliases", None) or () if isinstance(a, str)]
    out += _forms_strings(getattr(record, "forms", None))
    out += [x.statement for x in getattr(record, "lean", None) or () if isinstance(x, ProblemLean)]
    out += [r.note for r in getattr(record, "references", None) or () if isinstance(r.note, str)]
    return out


def lint_content(c: Content, exemptions: Iterable[dict[str, Any]] | None = None) -> list[str]:
    """Problems: every unexempted finding in every body, plus malformed or unused exemptions.
    ``exemptions`` defaults to ``content/lint-exemptions.yaml`` under the content root."""
    problems: list[str] = []
    if exemptions is None:
        exemptions, problems = load_exemptions(c.root)
    exemptions = list(exemptions)
    used = [False] * len(exemptions)
    for record in iter_records(c):
        rel = str(record.path.relative_to(c.root))
        texts = [record.body]
        # a problem's one-sentence statements of the Lean results it relies on are prose too
        texts += [x.statement for x in getattr(record, "lean", None) or () if isinstance(x, ProblemLean)]
        # and so is what a problem of our own says of the literature
        if isinstance(getattr(record, "literature_search", None), str):
            texts.append(record.literature_search)
        # and so is a member's hypothesis in words, shown wherever its condition is
        if isinstance(getattr(record, "hypothesis_phrase", None), str):
            texts.append(record.hypothesis_phrase)
        # and so is the name of a member's example, which names it as an argument of a construction
        if isinstance(getattr(record, "example_name", None), str):
            texts.append(record.example_name)
        findings = [f for t in texts for f in lint_body(t, rel)]
        # front-matter strings the site shows (statements and literature notes are linted in full
        # above; the rest only for mathematics outside TeX)
        findings += [f for t in display_strings(record) if t not in texts for f in lint_body(t, rel, MATH_RULES)]
        problems += _apply(findings, exemptions, used)
    if c.home is not None:
        # the front page: its introduction, and each featured item's title and blurb, are prose
        rel = str(c.home.path.relative_to(c.root))
        texts = [c.home.body] + [x for f in c.home.featured for x in (f.title, f.blurb)]
        problems += _apply([f for t in texts for f in lint_body(t, rel)], exemptions, used)
    for name, strings in (("conditions.yaml", [x for cd in c.conditions.values() for x in _forms_strings(cd.forms)]),
                          ("consistency.yaml", [x for r in c.consistency for x in
                                                ([r.note] if isinstance(r.note, str) else []) +
                                                [ref.note for ref in r.references if isinstance(ref.note, str)]])):
        problems += _apply([f for t in strings for f in lint_body(t, name, MATH_RULES)], exemptions, used)
    for e, u in zip(exemptions, used):
        if not u:
            problems.append(f"{EXEMPTIONS_FILE}: exemption {e['file']} [{e['rule']}] "
                            f"{e.get('match', '')!r} silences nothing; remove it")
    return problems


def _apply(findings: Iterable[Finding], exemptions: list[dict], used: list[bool]) -> list[str]:
    """The findings no exemption silences, as problems; marks the exemptions used."""
    problems = []
    for f in findings:
        hit = False
        for i, e in enumerate(exemptions):
            if e["file"] == f.file and e["rule"] == f.rule and e.get("match") in (None, f.text):
                used[i] = hit = True
        if not hit:
            problems.append(f"prose lint: {f}")
    return problems
