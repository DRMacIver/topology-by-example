"""Lint for the prose bodies of ``content/``: flag material that does not belong in reader-facing
mathematics (rules and reasons: ``content/STYLE.md``).

Four categories:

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
  note under ``## Conventions``.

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
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable

import yaml

from .content import Content, ProblemLean, iter_records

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


def _r(id: str, category: str, pattern: str, why: str, flags: int = 0, scope: str | None = None) -> Rule:
    return Rule(id, category, re.compile(pattern, flags), why, scope)


_I = re.IGNORECASE
_AUTHORS = r"Steen|Seebach|Engelking|Willard|Munkres|Kelley|Dugundji|Kunen|Clontz|Dabbs"
_TITLES = (r"Counterexamples in Topology|General Topology|Encyclopedia of General Topology|"
           r"Handbook of Set-Theoretic Topology")

RULES: tuple[Rule, ...] = (
    # Lean and Mathlib
    _r("lean-code", "lean", r"`[^`\n]+`",
       "code span: prose has no code; write mathematics in LaTeX, and leave Lean to the site's Lean view"),
    _r("lean-word", "lean", r"\b(?:Lean|Mathlib|mathlib)\b",
       "Lean/Mathlib talk: the site presents the Lean itself"),
    _r("lean-name", "lean", r"\bTopologyByExample\.|\bCounterexamples\.[A-Z]",
       "Lean declaration name"),
    _r("lean-instance", "lean", r"(?<!\bfor )\binstances?\b(?!\s+of\b)",
       "'instance' (Lean's instance search); 'for instance' and 'an instance of' are fine", _I),
    _r("lean-lexprod", "lean", r"×ₗ", "Lean notation for the lexicographic product"),
    # internal framing
    _r("internal-slice-id", "internal", r"\bS[0-9]+\b", "slice id"),
    _r("internal-slice", "internal", r"\bslices?\b", "'slice' is the project's term, not mathematics", _I),
    _r("internal-base", "internal", r"\b(?:base|top) (?:spaces?|rows?|library)\b",
       "'base space'/'top space' are the project's terms", _I),
    _r("internal-row", "internal", r"\brows?\b\s*[`\"“']?[01]{2,}|(?<![\w.,])[01]{4,}(?![\w.,])",
       "a row as a bit-string", _I),
    _r("internal-algorithm", "internal", r"\b(?:the|slice|our|this) algorithm\b",
       "'the algorithm' (the project's decision procedure)", _I),
    _r("internal-asserted", "internal", r"\basserted\b|\bwe assert\b",
       "'asserted' as a pipeline term (which values are stored)", _I),
    _r("internal-derived", "internal",
       r"\bderived values?\b|\((?:both |all )?derived\b|\bderived via\b|\b(?:is|are) derived\b",
       "'derived' as a pipeline term; say which theorem gives it, by link", _I),
    _r("internal-machinery", "internal",
       r"\btransfer theorems?\b|\bcrosswalks?\b|\bcontent/|\.ya?ml\b|\b(?:the|content) tool(?:s|ing)\b|\bgenerated check\b",
       "project machinery", _I),
    # inline citation
    _r("source-book", "source",
       r"\bthe book(?:'s)?\b|\bboth editions\b|\b(?:first|second) edition\b",
       "inline citation of the book: put it in the record's references", _I),
    _r("source-author", "source", rf"\b(?:{_AUTHORS})\b|{_TITLES}",
       "inline citation (author or title): put it in the record's references"),
    _r("source-pibase", "source", r"π-Base|\bpi-?Base\b|\b[PST][0-9]{6}\b",
       "inline citation of π-Base: put it in the record's references", _I),
    _r("source-example", "source", r"\bExamples? [0-9]+", "a book example number: put it in the references", _I),
    _r("source-page", "source", r"\bpp?\. ?[0-9]+", "a page number: put it in the references"),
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
    re.compile(r"(?<!\\)\$[^$\n]*?(?<!\\)\$"),  # inline maths
    re.compile(r"(?<=\])\([^)\s]*\)"),  # link targets
)
_CODE = re.compile(r"`[^`\n]+`")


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


def lint_body(body: str, file: str) -> list[Finding]:
    text = body
    for m in _MASKS:
        text = _mask(text, m)
    definition = _definition_section(text, file)
    out = []
    for rule in RULES:
        if rule.scope == "definition":
            if definition is None:
                continue
            scan = _mask(definition, _CODE)
        else:
            scan = text if rule.id == "lean-code" else _mask(text, _CODE)
        for m in rule.pattern.finditer(scan):
            line = scan.count("\n", 0, m.start()) + 1
            out.append(Finding(file, line, rule.id, rule.category, m.group(0), rule.why))
    return sorted(out, key=lambda f: (f.line, f.rule))


def load_exemptions(root: Path) -> tuple[list[dict], list[str]]:
    path = Path(root) / EXEMPTIONS_FILE
    if not path.is_file():
        return [], []
    try:
        raw = yaml.safe_load(path.read_text(encoding="utf-8")) or []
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
        for f in (f for t in texts for f in lint_body(t, rel)):
            hit = False
            for i, e in enumerate(exemptions):
                if e["file"] == rel and e["rule"] == f.rule and e.get("match") in (None, f.text):
                    used[i] = hit = True
            if not hit:
                problems.append(f"prose lint: {f}")
    for e, u in zip(exemptions, used):
        if not u:
            problems.append(f"{EXEMPTIONS_FILE}: exemption {e['file']} [{e['rule']}] "
                            f"{e.get('match', '')!r} silences nothing; remove it")
    return problems
