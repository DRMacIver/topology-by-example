"""The canonical layer: our own properties, spaces, operators, theorems, axioms and slices.

``content/`` (schema: ``content/README.md``) holds Markdown files with YAML front matter. This
module loads and validates them and evaluates what they imply:

* :func:`load_content` reads the tree; :func:`validate_content` checks ids, references, the
  status vocabulary, cross-ids (against the source layers and crosswalks, when given) and that
  asserted values do not contradict the theorems;
* :func:`space_row` derives a space's full row from its asserted values, its construction (via
  the transfer theorems of its operator) and the implications, with a derivation and a
  verification status for every value;
* :func:`evaluate` does the same for an expression over spaces and operators;
* :func:`grid` is the space x property grid over the **main** properties: every cell's value,
  derivation, status, and what the sources say;
* :func:`facts` lists a space's **facts**: its known values of the *secondary* properties
  (intermediate properties that theorems and value proofs pass through, but that are not columns
  of the grid or of any slice), positive ones first, with derivations.

The slice algorithm (``decide``), the slice check, the status roll-up and the CLI are in
:mod:`topology_by_example.slices` (run ``python -m topology_by_example.content``).
"""

from __future__ import annotations

import contextlib
import functools
import gc
import heapq
import os
import re
from copy import deepcopy
from dataclasses import dataclass, field, fields, replace
from functools import cached_property
from pathlib import Path
from typing import Any, Iterable, Mapping, Sequence

import yaml

try:
    from . import _query
except ImportError:  # standalone runs (e.g. Python 3.13 + pyganak) without the Rust extension
    _query = None  # type: ignore[assignment]
from . import REPO_ROOT, SOURCES_DIR
from .records import compact
from .yaml_load import front_matter_tree, front_matter_tree_with_dirs, safe_load_yaml

CONTENT_DIR = REPO_ROOT / "content"
ID_RE = re.compile(r"^[a-z0-9]+(-[a-z0-9]+)*$")
#: a property literal: ``<property id>`` or ``~<property id>``
LITERAL_RE = re.compile(r"^~?[a-z0-9]+(-[a-z0-9]+)*$")
PIBASE_P_RE = re.compile(r"^P[0-9]{6}$")
PIBASE_S_RE = re.compile(r"^S[0-9]{6}$")
PIBASE_T_RE = re.compile(r"^T[0-9]{6}$")

STATUSES = ("claimed", "proved", "lean")
STATUS_RANK = {s: i for i, s in enumerate(STATUSES)}
VALUES = ("true", "false", "independent", "unknown")
#: ``implication`` and ``transfer`` theorems are statements about properties that the derivation of
#: rows uses; a ``general`` theorem is any other result, stated in prose (with the Lean declaration
#: that proves it), cited by proofs but never used by the derivation. A ``characterisation`` says
#: that every space satisfying its hypotheses is homeomorphic to one of its listed ``spaces``; the
#: derivation uses the clauses it induces (:func:`induced_clauses`).
THEOREM_KINDS = ("implication", "transfer", "general", "characterisation")
RULES = ("iff-all", "all-implies")
#: A property's role: ``main`` properties are the columns of the grid and of slices (the grid rule
#: applies to them); ``secondary`` properties carry intermediate facts and appear only in theorems
#: and in the facts of spaces.
ROLES = ("main", "secondary")
# A secondary property may also be **uncounted** (``counted: false``). It takes part in values,
# theorems, transfers and derivations like any other, but the global bounds and the full-cube
# results range over :attr:`Content.counted_properties` only, and no slice lists it.

#: The book layers the ``steen-seebach`` cross-ids resolve against (the cross-id key names the book;
#: its ids are those of the second edition, the only edition used).
BOOKS = ("steen-seebach-2e",)

PROPERTY_KEYS = frozenset({"name", "aliases", "role", "cross_ids", "lean", "references", "definition_note", "forms",
                           "lean_invariant", "book_bundles", "added_date", "counted"})
#: The grammatical forms of a property (or a side condition) for the site's generated sentences:
#: ``predicate`` ("is separable", "satisfies the countable chain condition"), ``negation`` ("is not
#: separable"), ``plural`` ("are separable") and ``plural_negation`` ("are not separable"), all
#: required; and exactly one of ``adjective`` ("separable", for lists and combinations: "Lindelöf
#: and metrizable but not separable") and ``noun`` ("countable extent", where no adjective reads
#: naturally).
FORM_KEYS = frozenset({"adjective", "noun", "predicate", "negation", "plural", "plural_negation"})
FORM_PREDICATES = ("predicate", "negation", "plural", "plural_negation")
#: The grammatical forms of a space: ``subject``, its name as the subject of a sentence ("the
#: Sorgenfrey line"), required for a space that is an argument of a construction.
SPACE_FORM_KEYS = frozenset({"subject"})
#: A property's ``definition_note``, for the content checker and never shown to readers: when the
#: prose definition is an equivalent form of the formal one (``lean``), what the difference is
#: (``note``) and the Lean declarations that prove the equivalence (``lean``, a non-empty list;
#: the generated check confirms that they exist).
DEFINITION_NOTE_KEYS = frozenset({"note", "lean"})
PROPERTY_XIDS = frozenset({"steen-seebach", "pi-base", "mathlib"})
SPACE_KEYS = frozenset({"name", "aliases", "cross_ids", "construction", "requires", "lean", "conditions", "references",
                        "forms", "family", "hypothesis", "witness", "witness_proofs", "example", "order",
                        "hypothesis_phrase", "example_name"})
#: An established side condition of a space (``conditions`` entry): which condition, and its proof.
SPACE_CONDITION_KEYS = frozenset({"condition", "status", "lean", "lean_proof"})
#: A side condition (``content/conditions.yaml`` entry): its grammatical forms (FORM_KEYS), a
#: Lean proposition in the space variable ``X``, and optionally the property literals that imply it.
CONDITION_KEYS = frozenset({"id", "forms", "lean"})
CONDITION_OPTIONAL_KEYS = frozenset({"implied_by", "implied_by_proof"})
SPACE_XIDS = frozenset({"steen-seebach", "pi-base"})
SPACE_LEAN_KEYS = frozenset({"type", "module"})
#: The directory of the parameterised families (``families/<id>/index.md``, ``values/``, ``results/``).
FAMILIES_DIR = "families"
#: A family record: its name, the parameters in words, the named conditions on the parameters, its
#: Lean form (``binders``: the parameters as Lean binders; ``space``: the space as a Lean type in
#: them; ``module``: optional, where its theory is), references and its subject form.
FAMILY_KEYS = frozenset({"name", "aliases", "parameters", "conditions", "lean", "references", "forms"})
FAMILY_LEAN_KEYS = frozenset({"binders", "space", "module"})
#: A named condition on a family's parameters: what it says (``statement``, prose with TeX), its Lean
#: proposition in the parameters, and the conditions it implies (each checked in Lean by
#: ``implies_proof``, a term in a context where the condition is the hypothesis ``h_<id>``; default
#: ``inferInstance``).
#: ``property`` (optional): the property literal (``countable``, ``~finite``) that the condition says
#: of the family's space, so that a family value under this condition alone giving that literal merely
#: restates it (the site presents it so, see content/README.md "Family values").
FAMILY_CONDITION_KEYS = frozenset({"id", "statement", "lean", "implies", "implies_proof", "property"})
#: A value of a property (or an established side condition) for every member of a family whose
#: parameters satisfy the conditions ``when`` (``families/<id>/values/<slug>.md``).
FAMILY_VALUE_KEYS = frozenset({"property", "condition", "value", "when", "status", "lean", "lean_proof", "sources",
                               "references"})
#: The directory of a family's values, inside the family's directory.
VALUES_DIR = "values"
CONSTRUCTION_KEYS = frozenset({"operator", "args"})
#: ``problem`` is for an unknown value only: the open problem that asks it (the cell is then *explained*).
VALUE_KEYS = frozenset({"value", "cases", "status", "lean", "lean_proof", "sources", "references", "problem"})
#: A result about one space (``spaces/<id>/results/<slug>.md``): its short title, status and the
#: Lean declaration proving it, axioms beyond ZFC it assumes, an optional position on the page.
RESULT_KEYS = frozenset({"name", "status", "lean", "axioms", "order", "sources", "references"})
#: A result about a family (``families/<id>/results/<slug>.md``): as a result about a space, plus the
#: conditions on the parameters it assumes (``when``).
FAMILY_RESULT_KEYS = RESULT_KEYS | {"when"}
#: The directory of a space's results, inside the space's directory.
RESULTS_DIR = "results"
#: A case of an independent value: the axiom literals it assumes, the value under them, and its
#: own verification (``lean`` names a declaration of the form *axioms → property* or *axioms →
#: not property*).
CASE_KEYS = frozenset({"axioms", "value", "status", "lean", "lean_proof"})
SOURCE_KEYS = frozenset({"source", "locator"})
REFERENCE_KEYS = frozenset({"source", "locator", "note"})
OPERATOR_KEYS = frozenset({"name", "arity", "lean", "exchange", "notation", "phrase", "stub", "references"})
AXIOM_KEYS = frozenset({"name", "abbreviation", "negation", "consistency", "lean", "references"})
#: The ``note`` of an axiom's reference that cites the consistency of the axiom (relative to ZFC),
#: and of its negation: a note starting with these words (case-insensitive).
CONSISTENCY_NOTE = "consistency"
NEGATION_CONSISTENCY_NOTE = "consistency of the negation"
THEOREM_KEYS = frozenset(
    {"name", "kind", "hypotheses", "conclusion", "operator", "property", "rule", "clauses",
     "conditions", "exchange", "forward_lean", "lean_universe", "concerns", "axiom_implication", "axioms", "status", "lean", "lean_proof",
     "cross_ids", "sources", "references", "spaces"}
)
#: Mapping from theorem side conditions to canonical property literals.
SIDE_CONDITION_LITERAL: dict[str, tuple[str, bool]] = {
    "nonempty": ("empty-space-property", False),
    "nontrivial": ("subsingleton", False),
}
THEOREM_XIDS = frozenset({"pi-base", "mathlib"})
SLICE_KEYS = frozenset({"name", "properties", "ambient", "base_spaces", "top_space", "lean", "lean_name", "in_progress",
                        "order", "references", "chains", "conditional_spaces", "conditional", "combine", "sparse"})
#: How a study's witnesses combine its basic examples (a slice's ``combine``, default ``sum``): the
#: operator id of the nodes of its witness expressions. Every property of a ``sum`` study holds of a
#: disjoint sum exactly when it holds of both summands; every property of a ``product`` study holds
#: of a product of two nonempty spaces exactly when it holds of both factors (so the basic examples
#: of a product study must be nonempty: :data:`NONEMPTY`).
SLICE_COMBINES = ("sum", "product")
#: The side condition every factor of a product witness must satisfy (``content/conditions.yaml``).
NONEMPTY = "nonempty"
#: What a ``general`` theorem concerns (``concerns``): property, operator and space ids.
CONCERNS_KEYS = frozenset({"properties", "operators", "spaces"})
PROBLEM_KEYS = frozenset({"name", "origin", "status", "settled_by", "axioms", "studies", "properties",
                          "combinations", "cells", "literature_search", "notes", "lean", "references"})
#: An entry of a problem's ``cells`` list: a grid cell (space, main or secondary property) whose
#: value the problem asks; the cell's value file is ``value: unknown`` with ``problem: <id>``.
PROBLEM_CELL_KEYS = frozenset({"space", "property"})
#: What an ``origin: here`` problem's page says about the literature when the record gives no
#: ``literature_search`` of its own: the honest default, which never claims the question is new.
DEFAULT_LITERATURE_SEARCH = "We have not found this question in the literature, but we have not searched thoroughly."
#: An entry of a problem's ``lean`` list: a Lean declaration the problem's page relies on, and what
#: it proves, in one sentence of reader-facing prose.
PROBLEM_LEAN_KEYS = frozenset({"declaration", "statement"})
#: the front page's record (``content/home.md``): its featured items, each a link to a page
HOME_FILE = "home.md"
HOME_KEYS = frozenset({"featured"})
FEATURED_KEYS = frozenset({"link", "title", "blurb"})
#: Standalone glossary concepts (``content/glossary/<id>.md``): mathematical definitions that are
#: not properties, spaces, families, constructions, cardinal functions or axioms.
GLOSSARY_DIR = "glossary"
GLOSSARY_KEYS = frozenset({"name", "aliases", "topics", "summary", "references"})
#: Canonical topic facets for the glossary (slug -> reader-facing label, in display order).
GLOSSARY_TOPICS: tuple[tuple[str, str], ...] = (
    ("basics", "Foundations & general topology"),
    ("separation", "Separation & normality"),
    ("compactness", "Compactness & covering"),
    ("countability", "Countability & convergence"),
    ("connectedness", "Connectedness & continua"),
    ("metric-and-polish", "Metric, Polish & completeness"),
    ("order-and-domain", "Order & domain theory"),
    ("algebraic-and-finite", "Algebraic topology & finite spaces"),
    ("symmetry-and-groups", "Symmetry, homeomorphisms & groups"),
    ("set-theory-and-cardinals", "Set theory & cardinal functions"),
)
GLOSSARY_TOPIC_IDS = frozenset(slug for slug, _ in GLOSSARY_TOPICS)
#: what a featured item may link to, as a path relative to content/ (as in a body link): a page
#: of a record, a value of a space, or a result about a space
FEATURED_LINK_RE = re.compile(
    r"^(?:(?:properties|theorems|operators|axioms|slices|problems|glossary)/[a-z0-9-]+\.md"
    r"|spaces/[a-z0-9-]+/(?:index|[a-z0-9-]+|results/[a-z0-9-]+)\.md)$")
#: Where an open problem comes from: the literature (cited in ``references``) or this project.
PROBLEM_ORIGINS = ("literature", "here")
PROBLEM_STATUSES = ("open", "solved-here", "solved-elsewhere")
#: The Lean theorems about a slice's algorithm: the module that states them, the correctness
#: theorem and the completeness theorem (audited by the catalogue verifier).
SLICE_LEAN_KEYS = frozenset({"module", "correctness", "completeness"})
#: Optional keys of a slice's ``lean`` field: ``count``, the theorem that counts the realised rows
#: (exactly the consistent rows; for a study with open rows, between that number less the open
#: rows and that number).
SLICE_LEAN_OPTIONAL_KEYS = frozenset({"count"})
#: An entry of a slice's ``conditional`` list: completeness (and optionally the count) of the
#: slice assuming axiom literals, each statement taking the axioms' Lean statements as hypotheses.
SLICE_CONDITIONAL_KEYS = frozenset({"axioms", "completeness", "count", "except"})
#: The ``except`` field of a ``conditional`` entry: the open combinations the result leaves out
#: (each a list of property literals; it covers every open row containing it) and the Lean list of
#: those rows that the completeness theorem excludes.
SLICE_CONDITIONAL_EXCEPT_KEYS = frozenset({"combinations", "lean"})
LEAN_NAME_RE = re.compile(r"^[\w'₀-₉]+(\.[\w'₀-₉]+)*$")

Literal = tuple[str, bool]  # (property id, value)
#: A literal of a transfer clause: (role, property id, value); role is "result" or "argN".
RoleLiteral = tuple[str, str, bool]


# ---------------------------------------------------------------------------
# Model


@dataclass(frozen=True)
class Reference:
    """A bibliographic reference of a record (its ``references`` list): a source in
    ``data/sources/index.yaml``, a human-readable locator in it ("Example 48", "p. 22",
    "Section 3.8, p. 192", a π-Base id) and an optional note saying what it is for."""

    source: str
    locator: Any  # a non-empty string when valid (checked by validate_content)
    note: Any = None  # None or a non-empty string when valid


@dataclass(frozen=True)
class DefinitionNote:
    """A property's ``definition_note``: the prose defines the property by an equivalent form of its
    formal (Lean) definition. ``note`` says how they differ; ``lean`` names the declarations that
    prove them equivalent. For the content checker; never shown to readers."""

    note: str
    lean: tuple[str, ...]


@dataclass(frozen=True)
class Forms:
    """The grammatical forms of a property or side condition (FORM_KEYS)."""

    predicate: str  # "is separable", "satisfies the countable chain condition"
    negation: str  # "is not separable"
    plural: str  # "are separable"
    plural_negation: str  # "are not separable"
    adjective: str | None = None  # "separable"
    noun: str | None = None  # "countable extent" (when there is no adjective)

    @property
    def mention(self) -> str:
        """The property named inside a sentence or list: its adjective, else its noun."""
        return self.adjective or self.noun or ""

    @property
    def copular(self) -> bool:
        """Whether the predicates are exactly "is/are (not) <adjective>", so that several such
        properties can share the verb ("is Lindelöf and metrizable but not separable")."""
        return self.copular_for(True) and self.copular_for(False)

    def copular_for(self, value: bool) -> bool:
        """Whether the predicates for a subject that has (``value``) or lacks the property are
        "is/are <adjective>" or "is/are not <adjective>" ("is nonempty", but "is empty")."""
        a = self.adjective
        if a is None:
            return False
        if value:
            return (self.predicate, self.plural) == (f"is {a}", f"are {a}")
        return (self.negation, self.plural_negation) == (f"is not {a}", f"are not {a}")

    def verb(self, value: bool, plural: bool = False) -> str:
        """The predicate for a subject that has (``value``) or lacks the property."""
        if plural:
            return self.plural if value else self.plural_negation
        return self.predicate if value else self.negation


@dataclass
class Property:
    id: str
    name: str
    aliases: tuple[str, ...]
    cross_ids: dict[str, Any]
    lean: str | None
    body: str
    path: Path
    references: tuple[Reference, ...] = ()
    #: ``main`` (a column of the grid and of slices) or ``secondary`` (facts only); see ROLES.
    role: str = "main"
    #: When the prose definition is an equivalent form of the formal one: the explanation and the
    #: Lean declarations giving the equivalence (DEFINITION_NOTE_KEYS); not reader-facing.
    definition_note: DefinitionNote | None = None
    #: the grammatical forms the site's generated sentences use (FORM_KEYS); required
    forms: Forms | None = None
    #: the Lean declaration proving the property invariant under homeomorphism, of the shape
    #: ``∀ {X Y} [TopologicalSpace X] [TopologicalSpace Y], X ≃ₜ Y → (P X ↔ P Y)`` (checked by the
    #: generated file); a characterisation induces clauses only for properties that have one
    lean_invariant: str | None = None
    #: properties the book builds into its notion (its column is this property *and* these, e.g.
    #: ``[t2]`` for a property the book defines for Hausdorff spaces only): the book's mark is
    #: compared with the conjunction, and the crosswalks' records for the book's property with it
    book_bundles: tuple[str, ...] = ()
    #: Optional historical metadata. Scoring uses the reviewed property list.
    added_date: str | None = None
    #: Whether the property belongs to the vocabulary of the global bounds; see ROLES.
    counted: bool = True

    @property
    def main(self) -> bool:
        return self.role == "main"

    @property
    def pibase_literal(self) -> tuple[str, bool] | None:
        """The π-Base literal this property is: ``("P000056", True)`` for ``pi-base: P000056``,
        ``("P000056", False)`` for a negated cross-id ``pi-base: "~P000056"`` (the property is the
        negation of π-Base's); None without one."""
        return pibase_literal(self.cross_ids.get("pi-base"))


def pibase_literal(x: Any) -> tuple[str, bool] | None:
    """A property's π-Base cross-id as a literal (see :attr:`Property.pibase_literal`)."""
    if not isinstance(x, str):
        return None
    return (x[1:], False) if x.startswith("~") else (x, True)


@dataclass
class Operator:
    id: str
    name: str
    arity: int
    lean: str | None  # template with {arg1}, {arg2}, ...
    stub: bool
    body: str
    path: Path
    references: tuple[Reference, ...] = ()
    #: the construction as TeX, a template in {arg1}, {arg2}, ... (e.g. ``{arg1}^{\mathbb{N}}``)
    notation: str | None = None
    #: the construction in words, a noun phrase in {arg1}, {arg2}, ... with a lower-case initial
    #: ("the product of {arg1} and {arg2}"); None for "the <name> of <the arguments>"
    phrase: str | None = None
    #: the Lean proof of ``Nonempty (F X Y ≃ₜ F Y X)`` for a binary construction F that does not
    #: depend on the order of its arguments
    exchange: str | None = None

    def phrase_template(self) -> str:
        """The construction in words, a template in {arg1}, {arg2}, ...: ``phrase``, else "the
        <name, lower-case initial> of {arg1} and {arg2}"."""
        if self.phrase:
            return self.phrase
        name = self.name[:1].lower() + self.name[1:]
        args = [f"{{arg{i}}}" for i in range(1, self.arity + 1)]
        joined = args[0] if len(args) == 1 else ", ".join(args[:-1]) + " and " + args[-1]
        return f"the {name} of {joined}"


@dataclass
class Axiom:
    id: str
    name: str
    abbreviation: str | None
    consistency: str
    body: str
    path: Path
    references: tuple[Reference, ...] = ()
    #: the statement as a Lean proposition (checked to elaborate; consistency is not formalised)
    lean: str | None = None
    #: how the site writes the negation (``~<id>``), e.g. "$\mathfrak{t} > \aleph_1$" (inline TeX allowed); default: "¬" and the abbreviation
    negation: str | None = None


@dataclass(frozen=True)
class ProfileGenerator:
    """One proved input to the union construction, with one-based labels."""

    changes: tuple[int, ...]
    lean: str
    axiom: str | None = None


@dataclass(frozen=True)
class ProfileFamily:
    """Existence witnesses closed under unions of changes from a signed profile."""

    id: str
    initial: tuple[Literal, ...]
    fixed: tuple[int, ...]
    generators: tuple[ProfileGenerator, ...]
    property_lean: str
    seed_lean: str
    realise_lean: str
    body: str
    path: Path

    def active(self, assume: str | None = None) -> tuple[ProfileGenerator, ...]:
        """Include unconditional generators and at most one common hypothesis."""
        return tuple(g for g in self.generators if g.axiom is None or g.axiom == assume)


@dataclass
class ConsistencyRecord:
    """A set of axiom literals recorded as jointly consistent with ZFC (``content/consistency.yaml``),
    with the literature that shows it."""

    axioms: tuple[str, ...]
    references: tuple[Reference, ...]
    note: str | None = None


@dataclass(frozen=True)
class Case:
    """One case of an independent value: under ``axioms`` (axiom literals) the property has
    ``value``. Each case has its own verification: ``status``, and with status ``lean`` the
    declaration ``lean`` (of the form *axioms → property* or *axioms → not property*, the axiom
    statements as hypotheses in order) or a term ``lean_proof``."""

    axioms: tuple[str, ...]
    value: bool
    status: str | None = None
    lean: str | None = None
    lean_proof: str | None = None


@dataclass
class Value:
    """A directly asserted (or explicitly open) property value of a space."""

    space: str
    property: str
    value: str  # one of VALUES
    cases: tuple[Case, ...]
    status: str | None  # None only for value "unknown"
    lean: str | None
    lean_proof: str | None
    sources: tuple[dict, ...]
    body: str
    path: Path
    references: tuple[Reference, ...] = ()
    #: for an unknown value: an optional researched open problem (``None``: currently unknown)
    problem: str | None = None

    @property
    def bool_value(self) -> bool | None:
        v = self.value
        if v == "true":
            return True
        if v == "false":
            return False
        return None


@dataclass
class SpaceResult:
    """A result about one space, part of that space's own theory: stated in prose (``## Statement``)
    with the Lean declaration that proves it, like a general theorem. It is shown on the space's page
    (never on a page of its own), may be cited by any proof, and is never used by the derivation of
    rows. ``spaces/<space>/results/<id>.md``."""

    space: str
    id: str  # unique among the space's results
    name: str
    status: Any
    lean: str | None
    axioms: tuple[str, ...]
    #: position on the space's page (results without one follow, by id)
    order: int | None
    sources: tuple[dict, ...]
    body: str
    path: Path
    references: tuple[Reference, ...] = ()

    @property
    def key(self) -> str:
        """``<space>/<id>``: how the result is named across the content."""
        return f"{self.space}/{self.id}"


@dataclass(frozen=True)
class Condition:
    """A side condition a theorem may carry beyond its property literals ("$X$ is nonempty")."""

    id: str
    forms: Forms  # reader-facing wording ("is nonempty")
    lean: str  # a Lean proposition in the space variable X
    #: property literals ``(property id, value)`` each of which implies the condition for every
    #: space (``not compact`` implies ``nonempty``); the fixed verifier proves each
    implied_by: tuple[tuple[str, bool], ...] = ()
    #: a Lean term proving ``<literal> → <condition>`` for each literal of ``implied_by`` (the same
    #: term for all of them, elaborated at each)
    implied_by_proof: str | None = None

    def wording(self, var: str = "X") -> str:
        return f"${var}$ {self.forms.predicate}"


@dataclass(frozen=True)
class SpaceCondition:
    """A side condition established for a space, with its proof status."""

    condition: str
    status: Any
    lean: str | None = None
    lean_proof: str | None = None


@dataclass
class Space:
    id: str
    name: str
    aliases: tuple[str, ...]
    cross_ids: dict[str, Any]
    operator: str | None  # None: a base construction
    args: tuple[str, ...]
    requires: tuple[str, ...]
    lean: dict[str, str] | None
    body: str
    path: Path
    values: dict[str, Value] = field(default_factory=dict)
    references: tuple[Reference, ...] = ()
    #: side conditions established for the space (condition id -> its record)
    conditions: dict[str, SpaceCondition] = field(default_factory=dict)
    #: results about the space (``results/<id>.md``), in page order (``order``, then id)
    results: dict[str, SpaceResult] = field(default_factory=dict)
    #: its name as the subject of a sentence ("the Sorgenfrey line"); see SPACE_FORM_KEYS
    subject: str | None = None
    #: for a member of a parameterised family: the family's id (None for any other space)
    family: str | None = None
    #: for a member: the conditions on the family's parameters under which the whole row holds
    hypothesis: tuple[str, ...] = ()
    #: for a member: the witness, as a Lean term for each of the family's parameters
    witness: dict[str, str] = field(default_factory=dict)
    #: for a member: a Lean proof that the witness satisfies a condition of the hypothesis (condition
    #: id -> term; default ``inferInstance``)
    witness_proofs: dict[str, str] = field(default_factory=dict)
    #: for a member: the example its row is checked at (the witness), in words for a reader, a noun
    #: phrase that may carry TeX ("the natural numbers $\\mathbb{N}$")
    example: str | None = None
    #: for a member: its position among its family's members (smaller first; members without one
    #: come after those with one, by name)
    order: int | None = None
    #: for a member: its hypothesis in words for a reader ("$X$ is countably infinite"), shown wherever
    #: the member's condition is; None to join the conditions' statements
    hypothesis_phrase: str | None = None
    #: for a member: the example space's name, a noun phrase with its article usable mid-sentence
    #: ("the two-point discrete space"), which names the member where it is an argument of a
    #: construction; None to use the member's own subject or name
    example_name: str | None = None

    @property
    def pibase_ids(self) -> tuple[str, ...]:
        """The π-Base spaces this space's row covers: ``cross_ids.pi-base`` as a single id or a list."""
        return pibase_ids(self.cross_ids.get("pi-base"))

    @property
    def book_numbers(self) -> tuple[int, ...]:
        """The book examples this space's row covers (``cross_ids.steen-seebach``)."""
        x = self.cross_ids.get("steen-seebach")
        return tuple(x) if isinstance(x, list) else ()


def pibase_ids(x: Any) -> tuple[str, ...]:
    """A space's π-Base cross-id, ``S000003`` or ``[S000003, S000219]``, as a tuple of ids."""
    if isinstance(x, str):
        return (x,)
    if isinstance(x, list):
        return tuple(x)
    return ()


def hypothesis_text(c: "Content", sid: str) -> str:
    """A member's hypothesis in words (TeX source): its ``hypothesis_phrase`` if it has one, else its
    conditions' statements joined by "and" ("no condition" for none)."""
    sp = c.spaces[sid]
    if sp.hypothesis_phrase:
        return sp.hypothesis_phrase
    f = c.families.get(sp.family) if sp.family else None
    if f is None or not sp.hypothesis:
        return "no condition"
    return " and ".join(f.conditions[x].statement if x in f.conditions else x for x in sp.hypothesis)


def member_order_key(sp: "Space") -> tuple:
    """How a family's members are ordered wherever they are listed together: those with an
    ``order`` first, by it, then the others by name (then id)."""
    return (sp.order is None, sp.order if sp.order is not None else 0, sp.name, sp.id)


@dataclass(frozen=True)
class FamilyCondition:
    """A named condition on a family's parameters ("$X$ is uncountable")."""

    id: str
    statement: str  # reader-facing, with TeX: "$X$ is uncountable"
    lean: str  # a Lean proposition in the family's parameters
    #: conditions this one implies (each checked in Lean by ``implies_proof``)
    implies: tuple[str, ...] = ()
    #: a Lean term proving each implied condition where this one is the hypothesis ``h_<id>``
    implies_proof: str | None = None
    #: the property literal the condition says of the family's space (``("finite", False)`` for
    #: "$X$ is infinite"), or the side condition (``("nonempty", True)`` for "$X$ is nonempty"), if
    #: it is one; None otherwise
    property: tuple[str, bool] | None = None


@dataclass
class FamilyValue:
    """A value for every member of a family whose parameters satisfy ``when``: of a property
    (``property``) or, with ``condition``, a side condition established for the space."""

    family: str
    id: str
    property: str | None
    condition: str | None
    value: bool
    when: tuple[str, ...]
    status: Any
    lean: str | None
    lean_proof: str | None
    sources: tuple[dict, ...]
    body: str
    path: Path
    references: tuple[Reference, ...] = ()

    @property
    def key(self) -> str:
        """``<family>/<id>``: how the value is named across the content."""
        return f"{self.family}/{self.id}"

    @property
    def subject(self) -> str:
        return self.property or self.condition or ""


@dataclass
class FamilyResult:
    """A result about a family, for all parameters satisfying ``when`` (like a result about a
    space: stated in prose, proved by a Lean declaration quantified over the parameters, never used
    by the derivation of rows)."""

    family: str
    id: str
    name: str
    status: Any
    lean: str | None
    axioms: tuple[str, ...]
    order: int | None
    when: tuple[str, ...]
    sources: tuple[dict, ...]
    body: str
    path: Path
    references: tuple[Reference, ...] = ()

    @property
    def key(self) -> str:
        return f"{self.family}/{self.id}"


@dataclass
class Family:
    """A parameterised family of spaces (``families/<id>/index.md``). Its members are spaces
    (``spaces/<id>/``) with ``family: <this id>``, each a row of the grid with a hypothesis on the
    parameters and a witness; the family's values feed the rows of the members whose hypothesis
    implies their conditions (:func:`inherited_values`)."""

    id: str
    name: str
    aliases: tuple[str, ...]
    parameters: str  # the parameters in words
    conditions: dict[str, FamilyCondition]
    lean: dict[str, str] | None  # {binders, space, module?}
    body: str
    path: Path
    references: tuple[Reference, ...] = ()
    values: dict[str, FamilyValue] = field(default_factory=dict)
    results: dict[str, FamilyResult] = field(default_factory=dict)
    subject: str | None = None


@dataclass
class Theorem:
    id: str
    name: str
    kind: str
    axioms: tuple[str, ...]
    status: str
    lean: str | None
    lean_proof: str | None
    cross_ids: dict[str, Any]
    sources: tuple[dict, ...]
    body: str
    path: Path
    # implication
    hypotheses: tuple[Literal, ...] = ()
    conclusion: Literal | None = None  # None: the conclusion is `false`
    # transfer
    operator: str | None = None
    rule_property: str | None = None  # set for the rule shorthands
    rule: str | None = None
    clauses: tuple[tuple[RoleLiteral, ...], ...] = ()
    references: tuple[Reference, ...] = ()
    #: side conditions, as (role, condition id): role ``None`` for an implication (the space X),
    #: ``result`` or ``argN`` for a transfer theorem. A theorem with conditions is applied to a
    #: space only where each condition is established for it (``Space.conditions``), and is never
    #: part of a slice's implication basis or of the projected theory.
    conditions: tuple[tuple[str | None, str], ...] = ()
    #: for an ``iff-all`` transfer theorem with side conditions: the Lean proof (a declaration, or
    #: ``instance``) that its forward direction ("if every argument has P, so does the result") holds
    #: with no side condition. That clause then needs none (:meth:`clause_conditions`): the
    #: conditions are those of the converse only ("a product of Hausdorff spaces is Hausdorff",
    #: while "if X × Y is Hausdorff then X is" needs Y nonempty).
    forward_lean: str | None = None
    #: for a ``general`` theorem: the properties, operators and spaces it concerns (cross-links)
    concerns: dict[str, tuple[str, ...]] = field(default_factory=dict)
    #: for a ``general`` theorem relating axioms: (hypothesis literal, conclusion literal), e.g.
    #: ("ch", "b-equals-c"); used to infer joint consistency (see ``consistency_covered``)
    axiom_implication: tuple[str, str] | None = None
    #: for a ``characterisation``: the spaces one of which every space satisfying the hypotheses
    #: (and conditions) is homeomorphic to
    spaces: tuple[str, ...] = ()
    #: for an implication induced by a characterisation (:func:`induced_clauses`): its id (equal to
    #: ``id``); None for a theorem of the content
    induced_by: str | None = None
    shared_universe: bool = False
    #: for a transfer that also holds with its arguments exchanged: the clauses and side conditions
    #: it states, which its Lean proof is about; else None. ``clauses`` then has both orders. The
    #: two orders need different side conditions unless these are symmetric, so ``clauses`` has
    #: such conditions as hypotheses (:data:`SIDE_CONDITION_LITERAL`) and ``conditions`` does not.
    stated: tuple[tuple[tuple[RoleLiteral, ...], ...], tuple[tuple[str | None, str], ...]] | None = None

    @property
    def zfc(self) -> bool:
        return not self.axioms

    @property
    def unconditional(self) -> bool:
        """No side conditions: the theorem is a clause about every space."""
        return not self.conditions

    def clause_conditions(self, clause: Sequence[RoleLiteral]) -> tuple[tuple[str | None, str], ...]:
        """The side conditions one of the theorem's clauses needs: none for the forward clause of a
        theorem with ``forward_lean``, else all of :attr:`conditions`."""
        if self.forward_lean is not None and self.rule == "iff-all" and tuple(clause) == self.clauses[0]:
            return ()
        return self.conditions

    @property
    def stated_clauses(self) -> tuple[tuple[RoleLiteral, ...], ...]:
        """The clauses its Lean proof is about."""
        return self.clauses if self.stated is None else self.stated[0]

    @property
    def stated_conditions(self) -> tuple[tuple[str | None, str], ...]:
        """The side conditions its Lean proof assumes."""
        return self.conditions if self.stated is None else self.stated[1]

    def implication_clause(self) -> tuple[Literal, ...]:
        """The implication as a disjunction of literals."""
        cached = self.__dict__.get("_imp_clause")
        if cached is not None:
            return cached
        out = [(p, not v) for p, v in self.hypotheses]
        if self.conclusion is not None:
            out.append(self.conclusion)
        res = tuple(out)
        self.__dict__["_imp_clause"] = res
        return res

    def forbidden(self) -> frozenset[Literal]:
        """The assignment the implication rules out."""
        cached = self.__dict__.get("_forbidden")
        if cached is not None:
            return cached
        out = set(self.hypotheses)
        if self.conclusion is not None:
            out.add((self.conclusion[0], not self.conclusion[1]))
        res = frozenset(out)
        self.__dict__["_forbidden"] = res
        return res

    def properties(self) -> set[str]:
        if self.kind == "implication":
            return {p for p, _ in self.forbidden()}
        if self.kind == "characterisation":
            return {p for p, _ in self.hypotheses}
        if self.kind == "general":
            return set(self.concerns.get("properties", ()))
        return {p for c in self.clauses for _, p, _ in c}


@dataclass(frozen=True)
class ConditionalResult:
    """A result about a slice assuming axiom literals (``conditional`` of a slice record): Lean's
    ``completeness`` theorem states that, under the axioms' statements (as hypotheses, in order),
    a row is realised by a space iff it satisfies the slice's clauses (so every open row occurs);
    ``count``, if given, that the number of realised rows is then exactly the number of
    consistent rows.

    With ``except_combinations`` (the record's ``except``), the result leaves out the open rows that
    contain one of these combinations: completeness holds for every row outside the Lean list
    ``except_lean`` (which must be exactly those rows), and the count lies between the number of
    consistent rows less the excepted ones and the number of consistent rows."""

    axioms: tuple[str, ...]
    completeness: str
    count: str | None = None
    #: the open combinations the result does not settle (partial assignments, as literals)
    except_combinations: tuple[tuple[Literal, ...], ...] = ()
    #: the Lean list (``List (Row n)``) of the excepted rows, named in the completeness theorem
    except_lean: str | None = None


@dataclass
class Slice:
    id: str
    name: str
    properties: tuple[str, ...]
    base_spaces: tuple[str, ...]
    top_space: str | None
    body: str
    path: Path
    #: ``{module, correctness, completeness}``: the Lean declarations proving the slice's
    #: algorithm correct and complete, or None if not formalised.
    lean: dict[str, str] | None = None
    references: tuple[Reference, ...] = ()
    #: the Lean name of the slice's hand-written module and namespace under
    #: ``TopologyByExample.Slices`` (default: from the id, ``s1`` -> ``S1``)
    lean_name: str | None = None
    #: work in progress: checked like any slice, but left out of publishing builds of the site
    in_progress: bool = False
    #: position among the studies on the site's front page (None: after those with one)
    order: int | None = None
    #: chains of implications (theorem ids, in the order a reader follows them) whose resolvent is
    #: a clause over the slice's properties; part of the slice's basis with its single implications
    chains: tuple[tuple[str, ...], ...] = ()
    #: spaces outside the base library searched for examples of open combinations under the
    #: axioms of the open problem that asks about them (``slices.conditional_results``)
    conditional_spaces: tuple[str, ...] = ()
    #: results assuming axioms beyond ZFC (completeness, and the count, under them)
    conditional: tuple[ConditionalResult, ...] = ()
    #: how witnesses combine the basic examples: ``sum`` or ``product`` (SLICE_COMBINES)
    combine: str = "sum"
    #: A generated candidate/witness certificate, without any closure assumption.
    sparse: Any = None
    #: Ambient hypotheses assumed to hold for every space classified by this slice.
    ambient: tuple[str, ...] = ()


@dataclass(frozen=True)
class ProblemLean:
    """A Lean declaration a problem's page relies on, with what it proves in words."""

    declaration: str
    statement: str


@dataclass
class Problem:
    """An open (or solved) problem met by the project: ``content/problems/<id>.md``."""

    id: str
    name: str
    origin: str  # one of PROBLEM_ORIGINS
    status: str  # one of PROBLEM_STATUSES
    settled_by: str | None
    axioms: tuple[str, ...]
    studies: tuple[str, ...]
    properties: tuple[str, ...]
    combinations: tuple[tuple[Literal, ...], ...]
    notes: tuple[str, ...]
    body: str
    path: Path
    references: tuple[Reference, ...] = ()
    #: the Lean results the page relies on, each with a one-sentence statement
    lean: tuple[ProblemLean, ...] = ()
    #: the grid cells the problem asks, as (space, property) pairs
    cells: tuple[tuple[str, str], ...] = ()
    #: for a problem of our own (``origin: here``): what we know of its status in the literature,
    #: in a sentence (``DEFAULT_LITERATURE_SEARCH`` when the record gives none); ``None`` otherwise
    literature_search: str | None = None


@dataclass
class GlossaryEntry:
    """A standalone glossary concept (``content/glossary/<id>.md``): a mathematical concept defined
    on its own page because it is not already a property, space, family, construction, cardinal
    function or axiom."""

    id: str
    name: str
    aliases: tuple[str, ...]
    topics: tuple[str, ...]
    summary: str
    body: str
    path: Path
    references: tuple[Reference, ...] = ()


@dataclass
class Featured:
    """An item the front page features: a link to a page (``link``, relative to content/, as in a
    body link), its link text (``title``) and a sentence about it (``blurb``); both may carry TeX."""

    link: str
    title: str
    blurb: str


@dataclass
class Home:
    """The front page's record, ``content/home.md``: the introduction (its body) and the featured
    items, in order."""

    featured: tuple[Featured, ...]
    body: str
    path: Path


@dataclass(frozen=True)
class PropertyGroup:
    """A named group of main properties (``content/property-groups.yaml``), for presenting the main
    properties that no study lists ("Further compactness properties"). A property that a study
    lists is shown with its study instead; a group lists each property at most once."""

    id: str
    name: str
    properties: tuple[str, ...]
    #: the study or earlier group whose diagram of implications on the properties index this
    #: group's properties join (``None``: a diagram of their own)
    diagram: str | None = None


@dataclass(frozen=True)
class SpaceGroup:
    """A named group of spaces (``content/space-groups.yaml``), for the order of the grid's rows
    and the spaces index ("Ordinals and ordered spaces"): its entries are space ids and family ids
    (a family stands for all its members, in member order), in order."""

    id: str
    name: str
    entries: tuple[str, ...]


@dataclass(frozen=True)
class HighlightTheme:
    """A thematic band in ``content/highlights.yaml`` for grouping notable theorems."""

    id: str
    name: str


@dataclass(frozen=True)
class TheoremHighlight:
    """One curated notable theorem in ``content/highlights.yaml``."""

    theorem: str
    title: str | None
    blurb: str
    theme: str
    monograph: str | None = None
    front: bool = False


@dataclass(frozen=True)
class MonographHighlight:
    """One standalone monograph highlight in ``content/highlights.yaml`` (for non-slice monographs)."""

    title: str
    blurb: str
    lean_role: str | None = None


@dataclass
class Highlights:
    """Curated notable theorems and monograph highlights (``content/highlights.yaml``)."""

    themes: list[HighlightTheme] = field(default_factory=list)
    theorems: list[TheoremHighlight] = field(default_factory=list)
    monograph_highlights: dict[str, list[MonographHighlight]] = field(default_factory=dict)


@dataclass
class Content:
    root: Path
    properties: dict[str, Property] = field(default_factory=dict)
    operators: dict[str, Operator] = field(default_factory=dict)
    axioms: dict[str, Axiom] = field(default_factory=dict)
    spaces: dict[str, Space] = field(default_factory=dict)
    theorems: dict[str, Theorem] = field(default_factory=dict)
    slices: dict[str, Slice] = field(default_factory=dict)
    problems: list[str] = field(default_factory=list)
    #: side conditions theorems may carry (``content/conditions.yaml``)
    conditions: dict[str, Condition] = field(default_factory=dict)
    #: open problems (``content/problems/``); not to be confused with ``problems`` (load errors)
    open_problems: dict[str, Problem] = field(default_factory=dict)
    #: jointly consistent sets of axiom literals (``content/consistency.yaml``)
    consistency: list[ConsistencyRecord] = field(default_factory=list)
    #: the canonical order of the main properties, most basic first (``content/property-order.yaml``;
    #: empty if the file is absent), which breaks ties between derivations
    property_order: list[str] = field(default_factory=list)
    #: groups for the main properties that no study lists (``content/property-groups.yaml``; empty
    #: if the file is absent): how the grid and the properties index group them
    property_groups: list[PropertyGroup] = field(default_factory=list)
    #: named groups of spaces, in order, for the grid's rows and the spaces index
    #: (``content/space-groups.yaml``; empty if the file is absent)
    space_groups: list[SpaceGroup] = field(default_factory=list)
    #: curated notable theorems and monograph highlights (``content/highlights.yaml``; empty if absent)
    highlights: Highlights = field(default_factory=Highlights)
    #: the front page's introduction and featured items (``content/home.md``; ``None`` if absent)
    home: Home | None = None
    #: the parameterised families (``content/families/``); their members are in ``spaces``
    families: dict[str, Family] = field(default_factory=dict)
    #: Existential constructions used by the external profile counters.
    profile_families: dict[str, ProfileFamily] = field(default_factory=dict)
    #: standalone glossary concepts (``content/glossary/``)
    glossary: dict[str, GlossaryEntry] = field(default_factory=dict)
    #: cache of :func:`induced_clauses`
    _induced: list | None = field(default=None, init=False, repr=False, compare=False)
    #: cache of grounded clause graphs & occurrence tables for :func:`_combine`
    _combine_cache: dict = field(default_factory=dict, init=False, repr=False, compare=False)
    #: cache of characterisation theorem ids grouped by space id
    _char_by_space: dict | None = field(default=None, init=False, repr=False, compare=False)
    #: while :func:`load_content` runs: the files read ahead (:func:`_front_matter`)
    _front: dict = field(default_factory=dict, init=False, repr=False, compare=False)
    #: while :func:`load_content` runs: per-directory (names, dirs) read ahead
    _dirs: dict = field(default_factory=dict, init=False, repr=False, compare=False)
    #: resolved root if the content tree was verified symlink-free during load_content
    _symlink_free_root: Path | None = field(default=None, init=False, repr=False, compare=False)
    #: ``sparse_studies.laws_of``: the projection laws last made of this content, with the
    #: digest of the content they were made of
    _projection_laws: tuple | None = field(default=None, init=False, repr=False, compare=False)

    def __getstate__(self) -> dict:
        """Pickled without the grounded clauses (Rust objects) and without the memos that other
        code keeps on the content (some hold Rust objects too): all are rebuilt on demand."""
        keep = {f.name for f in fields(self)} | {"_rows", "_derived_case_cache"}
        state = {k: v for k, v in self.__dict__.items() if k in keep}
        state["_projection_laws"] = None
        state["_combine_cache"] = {}
        state["_front"] = {}
        state["_dirs"] = {}
        return state

    @property
    def main_properties(self) -> dict[str, Property]:
        """The main properties (the grid's columns), in content order."""
        return {pid: p for pid, p in self.properties.items() if p.main}

    @property
    def secondary_properties(self) -> dict[str, Property]:
        """The secondary properties (facts only), in content order."""
        return {pid: p for pid, p in self.properties.items() if not p.main}

    @property
    def counted_properties(self) -> dict[str, Property]:
        """The properties the global bounds range over, in content order; see ROLES."""
        return {pid: p for pid, p in self.properties.items() if p.counted}

    def members(self, fid: str) -> list[str]:
        """The members of a family, in member order (:func:`member_order_key`)."""
        return sorted((sid for sid, sp in self.spaces.items() if sp.family == fid),
                      key=lambda sid: member_order_key(self.spaces[sid]))

    def published_slices(self) -> dict[str, Slice]:
        """The slices that are not in progress."""
        return {sid: s for sid, s in self.slices.items() if not s.in_progress}

    def implications(self, axioms: Iterable[str] = ()) -> list[Theorem]:
        allowed = set(axioms)
        return [t for t in self.theorems.values() if t.kind == "implication" and set(t.axioms) <= allowed]

    def transfers(self, operator: str, axioms: Iterable[str] = ()) -> list[Theorem]:
        allowed = set(axioms)
        return [
            t for t in self.theorems.values()
            if t.kind == "transfer" and t.operator == operator and set(t.axioms) <= allowed
        ]

    @cached_property
    def _rows(self) -> RowCache:
        return RowCache()

    def share_derived_caches(self, other: Content) -> None:
        """Use ``other``'s caches of derived rows as this content's own.

        Only for a content from which the same rows follow as from ``other``: the same theorems,
        operators and axioms, and the same recorded values, conditions and arguments for each
        space the two have in common (a view that drops slices, or spaces nothing else is built
        from, qualifies)."""
        for name in ("_rows", "_combine_cache", "_induced", "_char_by_space"):
            self.__dict__[name] = getattr(other, name)
        if self.root == other.root and other._symlink_free_root is not None:
            self._symlink_free_root = other._symlink_free_root

    def scratch_copy(self) -> Content:
        """An independent copy of the recorded content, with empty memo caches.

        Every initialisable container and mutable record container is copied so edits to either
        content are isolated from the other; the caches derived from them (``_rows``,
        ``_induced`` and ``_derived_case_cache``) start empty on the copy and are recomputed on
        demand. This is much cheaper than ``deepcopy`` of a content whose rows have been computed.
        """
        spaces = {
            sid: replace(
                sp,
                cross_ids=dict(sp.cross_ids),
                lean=dict(sp.lean) if sp.lean is not None else None,
                values=dict(sp.values),
                conditions=dict(sp.conditions),
                results=dict(sp.results),
                witness=dict(sp.witness),
                witness_proofs=dict(sp.witness_proofs),
            )
            for sid, sp in self.spaces.items()
        }
        families = {
            fid: replace(
                fam,
                conditions=dict(fam.conditions),
                lean=dict(fam.lean) if fam.lean is not None else None,
                values=dict(fam.values),
                results=dict(fam.results),
            )
            for fid, fam in self.families.items()
        }
        highlights = Highlights(
            themes=list(self.highlights.themes),
            theorems=list(self.highlights.theorems),
            monograph_highlights={k: list(v) for k, v in self.highlights.monograph_highlights.items()},
        )
        home = replace(self.home) if self.home is not None else None
        return type(self)(
            root=self.root,
            properties=dict(self.properties),
            operators=dict(self.operators),
            axioms=dict(self.axioms),
            spaces=spaces,
            theorems=dict(self.theorems),
            slices=dict(self.slices),
            problems=list(self.problems),
            conditions=dict(self.conditions),
            open_problems=dict(self.open_problems),
            consistency=list(self.consistency),
            property_order=list(self.property_order),
            property_groups=list(self.property_groups),
            space_groups=list(self.space_groups),
            highlights=highlights,
            home=home,
            families=families,
            profile_families=dict(self.profile_families),
            glossary=dict(self.glossary),
        )



@contextlib.contextmanager
def no_collection():
    """Without the cyclic garbage collector, for a computation that makes millions of objects it
    keeps (the records of the content, the rows it derives): every collection in between walks
    them all again, a fifth to a third of the time of such a computation. What becomes garbage
    meanwhile is freed by reference counting, or by the collector afterwards. The uses nest."""
    was = gc.isenabled()
    gc.disable()
    try:
        yield
    finally:
        if was:
            gc.enable()


def _without_collection(function):
    @functools.wraps(function)
    def without_collection(*args, **kwargs):
        with no_collection():
            return function(*args, **kwargs)

    return without_collection


# ---------------------------------------------------------------------------
# Loading


class _Bad(Exception):
    pass


def split_front_matter(text: str) -> tuple[dict, str]:
    """(front matter mapping, body) of a Markdown file starting with a ``---`` YAML block."""
    if not text.startswith("---\n"):
        raise _Bad("does not start with a '---' front-matter line")
    end = text.find("\n---\n", 3)
    if end < 0:
        raise _Bad("front matter is not closed by a '---' line")
    try:
        meta = safe_load_yaml(text[4:end]) or {}
    except yaml.YAMLError as exc:
        raise _Bad(f"front matter is not valid YAML: {exc}") from None
    if not isinstance(meta, dict):
        raise _Bad("front matter is not a mapping")
    return meta, text[end + 5 :].strip() + "\n"


def _front_matter(c: Content, path: Path, key: str | None = None) -> tuple[dict, str]:
    """:func:`split_front_matter` of the file's text. :func:`load_content` reads the plain files
    of the content ahead, all at once (``c._front``, :func:`~.yaml_load.front_matter_tree`); any
    other file is read here. ``key`` is ``str(path)``, for a caller that has it more cheaply
    (:func:`_dir_prefix` of the directory, and the name)."""
    if c._front:
        hit = c._front.pop(str(path) if key is None else key, None)
        if hit is not None:
            return hit
    return split_front_matter(path.read_text(encoding="utf-8"))


def _dir_prefix(d: Path) -> str:
    """What ``str(d / name)`` is ``name`` after."""
    text = str(d)
    return "" if text == "." else text if text.endswith("/") else text + "/"


def _md_names(d: Path, c: Content | None = None) -> list[str]:
    """The names of ``sorted(d.glob("*.md"))`` (a sorted list of paths in one directory is in the
    order of their names; like ``glob``, nothing for a directory that cannot be listed)."""
    if c is not None and c._dirs:
        hit = c._dirs.get(str(d))
        if hit is not None:
            return [n for n in hit[0] if n.endswith(".md")]
    try:
        names = os.listdir(d)
    except OSError:
        return []
    return sorted(n for n in names if n.endswith(".md"))


def _md_stem(name: str) -> str:
    """``Path(name).stem`` for a name that ends with ``.md``."""
    stem = name[:-3]
    return stem if stem.lstrip(".") else name


def _scan(d: Path, c: Content | None = None) -> tuple[list[str], list[str]]:
    """The entries of a directory, as ``sorted(d.iterdir())`` has them: (the names of all of
    them, the names of those that are directories), each in order."""
    if c is not None and c._dirs:
        hit = c._dirs.get(str(d))
        if hit is not None:
            return hit

    def is_dir(entry: os.DirEntry) -> bool:  # as Path.is_dir: false for what cannot be examined
        try:
            return entry.is_dir()
        except OSError:
            return False

    with os.scandir(d) as it:
        entries = list(it)
    return sorted(e.name for e in entries), sorted(e.name for e in entries if is_dir(e))


def _str(meta: dict, key: str, required: bool = True) -> str | None:
    v = meta.get(key)
    if v is None:
        if required:
            raise _Bad(f"missing {key!r}")
        return None
    if not isinstance(v, str) or not v.strip():
        raise _Bad(f"{key!r} must be a non-empty string")
    return v


def _str_list(meta: dict, key: str) -> tuple[str, ...]:
    v = meta.get(key) or []
    if not isinstance(v, list) or not all(isinstance(x, str) and x for x in v):
        raise _Bad(f"{key!r} must be a list of strings")
    return tuple(v)


def _member_order(meta: dict) -> int | None:
    v = meta.get("order")
    if v is not None and (not isinstance(v, int) or isinstance(v, bool)):
        raise _Bad("'order' must be an integer (the member's position among its family's members)")
    return v


def _mapping(meta: dict, key: str, allowed: frozenset[str]) -> dict:
    v = meta.get(key) or {}
    if not isinstance(v, dict):
        raise _Bad(f"{key!r} must be a mapping")
    extra = set(v) - allowed
    if extra:
        raise _Bad(f"unknown {key} key(s): {', '.join(sorted(extra))}")
    return v


def _definition_note(meta: dict) -> DefinitionNote | None:
    v = meta.get("definition_note")
    if v is None:
        return None
    if not isinstance(v, dict):
        raise _Bad("'definition_note' must be a mapping")
    _check_keys(v, DEFINITION_NOTE_KEYS)
    note = _str(v, "note")
    decls = _str_list(v, "lean")
    if not decls:
        raise _Bad("'definition_note' needs 'lean': the declarations proving the equivalence")
    bad = [d for d in decls if not LEAN_NAME_RE.match(d)]
    if bad:
        raise _Bad(f"'definition_note' lean: not a Lean name: {', '.join(bad)}")
    return DefinitionNote(note, decls)


def _forms(raw: Any, required: bool = True) -> Forms | None:
    """A ``forms`` mapping (FORM_KEYS)."""
    if raw is None:
        if required:
            raise _Bad("missing 'forms' (predicate, negation, plural, plural_negation, and adjective or noun)")
        return None
    if not isinstance(raw, dict):
        raise _Bad("'forms' must be a mapping")
    extra = set(raw) - FORM_KEYS
    if extra:
        raise _Bad(f"unknown form(s): {', '.join(sorted(extra))}")
    vals = {}
    for k in FORM_KEYS:
        v = raw.get(k)
        if v is None:
            continue
        if not isinstance(v, str) or not v.strip() or v != v.strip():
            raise _Bad(f"form {k!r} must be a non-empty string without surrounding spaces")
        vals[k] = v
    missing = [k for k in FORM_PREDICATES if k not in vals]
    if missing:
        raise _Bad(f"missing form(s): {', '.join(missing)}")
    if ("adjective" in vals) == ("noun" in vals):
        raise _Bad("'forms' must give exactly one of 'adjective' and 'noun'")
    return Forms(**vals)


def _space_subject(meta: dict) -> str | None:
    raw = meta.get("forms")
    if raw is None:
        return None
    if not isinstance(raw, dict) or set(raw) - SPACE_FORM_KEYS:
        raise _Bad("'forms' must be {subject: <the name as the subject of a sentence>}")
    v = raw.get("subject")
    if not isinstance(v, str) or not v.strip():
        raise _Bad("forms.subject must be a non-empty string")
    return v


def _check_keys(meta: dict, allowed: frozenset[str]) -> None:
    extra = set(meta) - allowed
    if extra:
        raise _Bad(f"unknown field(s): {', '.join(sorted(extra))}")


def parse_literal(text: Any) -> Literal:
    if not isinstance(text, str):
        raise _Bad(f"literal {text!r} is not a string")
    neg = text.startswith("~")
    pid = text[1:] if neg else text
    if not ID_RE.match(pid):
        raise _Bad(f"literal {text!r}: {pid!r} is not a kebab-case id")
    return pid, not neg


def parse_role_literal(text: Any) -> RoleLiteral:
    if not isinstance(text, str):
        raise _Bad(f"clause literal {text!r} is not a string")
    neg = text.startswith("~")
    body = text[1:] if neg else text
    role, dot, pid = body.partition(".")
    if not dot or not (role == "result" or re.fullmatch(r"arg[1-9][0-9]*", role)) or not ID_RE.match(pid):
        raise _Bad(f"clause literal {text!r} is not of the form [~]result.<id> or [~]argN.<id>")
    return role, pid, not neg


def literal_str(lit: Literal) -> str:
    return lit[0] if lit[1] else "~" + lit[0]


def _sources(meta: dict) -> tuple[dict, ...]:
    raw = meta.get("sources") or []
    if not isinstance(raw, list):
        raise _Bad("'sources' must be a list")
    out = []
    for s in raw:
        if not isinstance(s, dict) or set(s) - SOURCE_KEYS or not isinstance(s.get("source"), str):
            raise _Bad(f"source entry {s!r} must be {{source: <bibliography id>, locator: <text>}}")
        out.append(dict(s))
    return tuple(out)


def _references(meta: dict) -> tuple[Reference, ...]:
    """The ``references`` list: its shape here; locators, notes and source ids in
    :func:`validate_content`."""
    raw = meta.get("references") or []
    if not isinstance(raw, list):
        raise _Bad("'references' must be a list")
    out = []
    for r in raw:
        if not isinstance(r, dict) or set(r) - REFERENCE_KEYS or not isinstance(r.get("source"), str):
            raise _Bad(f"reference {r!r} must be {{source: <bibliography id>, locator: <text>, note?: <text>}}")
        out.append(Reference(r["source"], r.get("locator"), r.get("note")))
    return tuple(out)


def _status_fields(meta: dict) -> tuple[str | None, str | None, str | None]:
    status = meta.get("status")
    lean = meta.get("lean")
    proof = meta.get("lean_proof")
    for k, v in (("lean", lean), ("lean_proof", proof)):
        if v is not None and (not isinstance(v, str) or not v.strip()):
            raise _Bad(f"{k!r} must be a non-empty string")
    return status, lean, proof


def expand_rule(rule: str, prop: str, arity: int) -> tuple[tuple[RoleLiteral, ...], ...]:
    """Clauses of a rule shorthand: ``all-implies`` (every argument has P => the result has P),
    ``iff-all`` (that, plus: the result has P => each argument has P)."""
    args = [f"arg{i}" for i in range(1, arity + 1)]
    out = [tuple((a, prop, False) for a in args) + (("result", prop, True),)]
    if rule == "iff-all":
        out += [(("result", prop, False), (a, prop, True)) for a in args]
    return tuple(out)


def _load_dir(root: Path, sub: str, content: Content, parse) -> None:
    d = root / sub
    if content._dirs:
        if str(d) not in content._dirs and not d.is_dir():
            return
    elif not d.is_dir():
        return
    prefix = _dir_prefix(d)
    for name in _md_names(d, content):
        if name == "README.md":
            continue
        path = d / name
        try:
            meta, body = _front_matter(content, path, prefix + name)
            parse(_md_stem(name), meta, body, path)
        except _Bad as exc:
            content.problems.append(f"{path.relative_to(root)}: {exc}")


@_without_collection
def load_content(root: Path | str = CONTENT_DIR, *, study_manifests: bool = True) -> Content:
    """Load ``content/``. Malformed files are reported in ``Content.problems`` and skipped."""
    root = Path(root)
    c = Content(root)
    front, dirs, has_symlinks = front_matter_tree_with_dirs(root)
    c._front = front
    c._dirs = dirs
    if not has_symlinks and dirs:
        c._symlink_free_root = root.resolve()
    try:
        _load_content(c, root, study_manifests)
    finally:
        c._front = {}
        c._dirs = {}
    return c


_EXCHANGED = {"arg1": "arg2", "arg2": "arg1"}


def _exchange_clause(clause: Sequence[RoleLiteral]) -> tuple[RoleLiteral, ...]:
    """The clause with the two arguments exchanged."""
    return tuple((_EXCHANGED.get(role, role), p, v) for role, p, v in clause)


def _load_content(c: Content, root: Path, study_manifests: bool) -> None:
    def prop(pid, meta, body, path):
        _check_keys(meta, PROPERTY_KEYS)
        role = meta.get("role", "main")
        if role not in ROLES:
            raise _Bad(f"'role' must be one of {', '.join(ROLES)}")
        counted = meta.get("counted", True)
        if not isinstance(counted, bool):
            raise _Bad("'counted' must be true or false")
        if not counted and role == "main":
            raise _Bad("only a secondary property may have 'counted: false'")
        added_date = _str(meta, "added_date", required=False)
        if added_date is not None and not re.fullmatch(r"\d{4}-\d{2}-\d{2}", added_date):
            raise _Bad("'added_date' must be an ISO date YYYY-MM-DD")
        c.properties[pid] = Property(
            pid, _str(meta, "name"), _str_list(meta, "aliases"), _mapping(meta, "cross_ids", PROPERTY_XIDS),
            _str(meta, "lean", required=False), body, path, _references(meta), role,
            _definition_note(meta), _forms(meta.get("forms")), _str(meta, "lean_invariant", required=False),
            tuple(_str_list(meta, "book_bundles")), added_date, counted,
        )

    def op(oid, meta, body, path):
        _check_keys(meta, OPERATOR_KEYS)
        arity = meta.get("arity")
        if not isinstance(arity, int) or isinstance(arity, bool) or arity < 1:
            raise _Bad("'arity' must be a positive integer")
        stub = meta.get("stub", False)
        if not isinstance(stub, bool):
            raise _Bad("'stub' must be true or false")
        phrase = _str(meta, "phrase", required=False)
        named = sorted(set(re.findall(r"\{arg(\d+)\}", phrase or "")))
        if phrase is not None and (named != sorted(str(i) for i in range(1, arity + 1)) or phrase[:1].isupper()):
            raise _Bad("'phrase' must be the construction in words with a lower-case initial, naming each argument "
                       "{arg1}, ... (\"the product of {arg1} and {arg2}\")")
        c.operators[oid] = Operator(oid, _str(meta, "name"), arity, _str(meta, "lean", required=False), stub, body, path,
                                    _references(meta), _str(meta, "notation", required=False), phrase,
                                    _str(meta, "exchange", required=False))
        if arity != 2 and "exchange" in meta:
            raise _Bad("'exchange' goes with a construction of two arguments")

    def ax(aid, meta, body, path):
        _check_keys(meta, AXIOM_KEYS)
        c.axioms[aid] = Axiom(aid, _str(meta, "name"), _str(meta, "abbreviation", required=False),
                              _str(meta, "consistency"), body, path, _references(meta),
                              _str(meta, "lean", required=False), _str(meta, "negation", required=False))

    def thm(tid, meta, body, path):
        _check_keys(meta, THEOREM_KEYS)
        kind = meta.get("kind")
        if "forward_lean" in meta and kind != "transfer":
            raise _Bad("'forward_lean' is a field of transfer theorems only")
        if kind not in THEOREM_KINDS:
            raise _Bad(f"'kind' must be one of {', '.join(THEOREM_KINDS)}")
        status, lean, proof = _status_fields(meta)
        t = Theorem(
            tid, _str(meta, "name"), kind, _str_list(meta, "axioms"), status, lean, proof,
            _mapping(meta, "cross_ids", THEOREM_XIDS), _sources(meta), body, path,
            references=_references(meta),
        )
        if "lean_universe" in meta:
            if kind != "transfer" or meta["lean_universe"] != "shared":
                raise _Bad("'lean_universe' must be 'shared' on a transfer theorem")
            t.shared_universe = True
        raw_conds = meta.get("conditions") or []
        if not isinstance(raw_conds, list) or not all(isinstance(x, str) and x for x in raw_conds):
            raise _Bad("'conditions' must be a list of condition ids (argN.<id> or result.<id> for a transfer)")
        if kind == "general":
            for k in ("hypotheses", "conclusion", "operator", "property", "rule", "clauses", "conditions"):
                if k in meta:
                    raise _Bad(f"{k!r} is not a field of a general theorem (state it in the body)")
            raw = meta.get("concerns") or {}
            if not isinstance(raw, dict) or set(raw) - CONCERNS_KEYS:
                raise _Bad("'concerns' must be a mapping with keys among properties, operators, spaces")
            t.concerns = {k: _str_list(raw, k) for k in raw}
            ai = meta.get("axiom_implication")
            if ai is not None:
                if not isinstance(ai, dict) or set(ai) != {"hypothesis", "conclusion"} \
                        or not all(isinstance(v, str) and v for v in ai.values()):
                    raise _Bad("'axiom_implication' must be {hypothesis: <axiom literal>, conclusion: <axiom literal>}")
                t.axiom_implication = (ai["hypothesis"], ai["conclusion"])
            c.theorems[tid] = t
            return
        if "axiom_implication" in meta:
            raise _Bad("'axiom_implication' is a field of general theorems only")
        if "concerns" in meta:
            raise _Bad("'concerns' is a field of general theorems only")
        if "spaces" in meta and kind != "characterisation":
            raise _Bad("'spaces' is a field of characterisations only")
        if kind == "characterisation":
            for k in ("conclusion", "operator", "property", "rule", "clauses"):
                if k in meta:
                    raise _Bad(f"{k!r} is not a field of a characterisation")
            conds = []
            for x in raw_conds:
                if not ID_RE.match(x):
                    raise _Bad(f"condition {x!r} of a characterisation is a condition id")
                conds.append((None, x))
            t.conditions = tuple(conds)
            hyps = meta.get("hypotheses")
            if not isinstance(hyps, list) or not hyps:
                raise _Bad("'hypotheses' must be a non-empty list of literals")
            t.hypotheses = tuple(parse_literal(h) for h in hyps)
            t.spaces = _str_list(meta, "spaces")
            if not t.spaces:
                raise _Bad("'spaces' must be a non-empty list of space ids")
            c.theorems[tid] = t
            return
        if kind == "implication":
            for k in ("operator", "property", "rule", "clauses"):
                if k in meta:
                    raise _Bad(f"{k!r} is a transfer field")
            conds = []
            for x in raw_conds:
                if not ID_RE.match(x):
                    raise _Bad(f"condition {x!r} of an implication is a condition id")
                conds.append((None, x))
            t.conditions = tuple(conds)
            hyps = meta.get("hypotheses")
            if not isinstance(hyps, list) or not hyps:
                raise _Bad("'hypotheses' must be a non-empty list of literals")
            t.hypotheses = tuple(parse_literal(h) for h in hyps)
            concl = meta.get("conclusion")
            if concl is False:
                t.conclusion = None
            else:
                t.conclusion = parse_literal(concl)
        else:
            for k in ("hypotheses", "conclusion"):
                if k in meta:
                    raise _Bad(f"{k!r} is an implication field")
            t.operator = _str(meta, "operator")
            if ("rule" in meta) == ("clauses" in meta):
                raise _Bad("a transfer theorem gives exactly one of 'rule' (with 'property') or 'clauses'")
            if "rule" in meta:
                if meta["rule"] not in RULES:
                    raise _Bad(f"'rule' must be one of {', '.join(RULES)}")
                t.rule = meta["rule"]
                t.rule_property = _str(meta, "property")
                if not ID_RE.match(t.rule_property):
                    raise _Bad("'property' must be a kebab-case id")
            else:
                if "property" in meta:
                    raise _Bad("'property' goes with 'rule'")
                raw = meta["clauses"]
                if not isinstance(raw, list) or not raw or not all(isinstance(x, list) and x for x in raw):
                    raise _Bad("'clauses' must be a non-empty list of non-empty lists of literals")
                t.clauses = tuple(tuple(parse_role_literal(lit) for lit in cl) for cl in raw)
            conds = []
            for x in raw_conds:
                role, dot, cid = x.partition(".")
                if not dot or not (role == "result" or re.fullmatch(r"arg[1-9][0-9]*", role)) or not ID_RE.match(cid):
                    raise _Bad(f"condition {x!r} of a transfer theorem is not of the form argN.<id> or result.<id>")
                conds.append((role, cid))
            t.conditions = tuple(conds)
            fl = meta.get("forward_lean")
            if fl is not None:
                if not isinstance(fl, str) or not fl.strip():
                    raise _Bad("'forward_lean' must be a Lean declaration or 'instance'")
                if t.rule != "iff-all" or not t.conditions:
                    raise _Bad("'forward_lean' goes with 'rule: iff-all' and side conditions: it proves the "
                               "forward direction without them")
                if status != "lean":
                    raise _Bad("'forward_lean' needs 'status: lean'")
                t.forward_lean = fl
            exchange = meta.get("exchange", False)
            if not isinstance(exchange, bool):
                raise _Bad("'exchange' must be true or false")
            if exchange:
                if t.rule is not None:
                    raise _Bad("'exchange' goes with 'clauses': a rule is the same for either order of the arguments")
                t.stated = (t.clauses, t.conditions)
                if {(_EXCHANGED.get(role, role), cid) for role, cid in t.conditions} != set(t.conditions):
                    for _, cid in t.conditions:
                        if cid not in SIDE_CONDITION_LITERAL:
                            raise _Bad(f"'exchange' cannot be used with the condition {cid!r} on one argument")
                    literals = [(role, *SIDE_CONDITION_LITERAL[cid]) for role, cid in t.conditions]
                    needed = tuple((role, p, not v) for role, p, v in literals)
                    t.clauses = tuple(needed + cl for cl in t.clauses)
                    t.conditions = ()
                seen = {frozenset(cl) for cl in t.clauses}
                t.clauses += tuple(cl for cl in map(_exchange_clause, t.clauses) if frozenset(cl) not in seen)
        c.theorems[tid] = t

    def sl(sid, meta, body, path):
        _check_keys(meta, SLICE_KEYS)
        ambient = _str_list(meta, "ambient")
        sparse = None
        if "sparse" in meta:
            from .sparse_studies import load_sparse
            dense_fields = {"base_spaces", "top_space", "combine", "conditional_spaces", "conditional"}
            if dense_fields & set(meta):
                raise _Bad("a sparse study cannot specify dense algorithm fields: " + ", ".join(sorted(dense_fields & set(meta))))
            try:
                sparse = load_sparse(root, meta["sparse"], _str_list(meta, "properties"), ambient,
                                     read_manifest=study_manifests)
            except ValueError as exc:
                raise _Bad(str(exc)) from exc
        elif ambient:
            raise _Bad("'ambient' hypotheses are currently supported only on sparse studies")
        lean = meta.get("lean")
        if lean is not None:
            if sparse is not None:
                raise _Bad("sparse studies use witness inventories and SAT, omit the lean field")
            required, optional = SLICE_LEAN_KEYS, SLICE_LEAN_OPTIONAL_KEYS
            if (not isinstance(lean, dict) or not required <= set(lean)
                    or set(lean) - required - optional
                    or not all(isinstance(v, str) and LEAN_NAME_RE.match(v) for v in lean.values())):
                raise _Bad("'lean' must be null or {module: <module>, correctness: <declaration>, "
                           "completeness: <declaration>, count?: <declaration>}, each a Lean name")
        conditional = []
        raw_cond = meta.get("conditional") or []
        if not isinstance(raw_cond, list):
            raise _Bad("'conditional' must be a list of {axioms: [<axiom literal>, ...], completeness: <declaration>, "
                       "count?: <declaration>}")
        for x in raw_cond:
            if (not isinstance(x, dict) or not {"axioms", "completeness"} <= set(x) or set(x) - SLICE_CONDITIONAL_KEYS
                    or not isinstance(x["axioms"], list) or not x["axioms"]
                    or not all(isinstance(a, str) and a for a in x["axioms"])
                    or not all(isinstance(x[k], str) and LEAN_NAME_RE.match(x[k]) for k in ("completeness", "count")
                               if k in x)):
                raise _Bad("each entry of 'conditional' is {axioms: [<axiom literal>, ...] (at least one), "
                           "completeness: <declaration>, count?: <declaration>, except?: {combinations, lean}}")
            exc, exc_lean = (), None
            if "except" in x:
                raw_exc = x["except"]
                if (not isinstance(raw_exc, dict) or set(raw_exc) != SLICE_CONDITIONAL_EXCEPT_KEYS
                        or not isinstance(raw_exc["combinations"], list) or not raw_exc["combinations"]
                        or not all(isinstance(cl, list) and cl for cl in raw_exc["combinations"])
                        or not isinstance(raw_exc["lean"], str) or not LEAN_NAME_RE.match(raw_exc["lean"])):
                    raise _Bad("'except' of a conditional result is {combinations: [[<property literal>, ...], ...] "
                               "(at least one), lean: <the Lean list of the excepted rows>}")
                exc = tuple(tuple(parse_literal(t) for t in cl) for cl in raw_exc["combinations"])
                exc_lean = raw_exc["lean"]
            conditional.append(ConditionalResult(tuple(x["axioms"]), x["completeness"], x.get("count"), exc,
                                                 exc_lean))
        in_progress = meta.get("in_progress", False)
        if not isinstance(in_progress, bool):
            raise _Bad("'in_progress' must be true or false")
        lean_name = _str(meta, "lean_name", required=False)
        if lean_name is not None and not re.fullmatch(r"[A-Z][A-Za-z0-9]*", lean_name):
            raise _Bad("'lean_name' must be a capitalised Lean identifier such as S2")
        order = meta.get("order")
        if order is not None and (not isinstance(order, int) or isinstance(order, bool)):
            raise _Bad("'order' must be an integer")
        combine = meta.get("combine", "sum")
        if combine not in SLICE_COMBINES:
            raise _Bad(f"'combine' must be one of {', '.join(SLICE_COMBINES)}")
        raw_chains = meta.get("chains") or []
        if not isinstance(raw_chains, list) or not all(
                isinstance(ch, list) and ch and all(isinstance(x, str) and x for x in ch) for ch in raw_chains):
            raise _Bad("'chains' must be a list of chains, each a non-empty list of theorem ids")
        c.slices[sid] = Slice(sid, _str(meta, "name"), _str_list(meta, "properties"), _str_list(meta, "base_spaces"),
                              _str(meta, "top_space", required=sparse is None), body, path, lean, _references(meta), lean_name, in_progress,
                              order, tuple(tuple(ch) for ch in raw_chains), _str_list(meta, "conditional_spaces"),
                              tuple(conditional), combine, sparse, ambient)

    def prob(pid, meta, body, path):
        _check_keys(meta, PROBLEM_KEYS)
        origin, status = meta.get("origin"), meta.get("status")
        if origin not in PROBLEM_ORIGINS:
            raise _Bad(f"'origin' must be one of {', '.join(PROBLEM_ORIGINS)}")
        if status not in PROBLEM_STATUSES:
            raise _Bad(f"'status' must be one of {', '.join(PROBLEM_STATUSES)}")
        raw_lean = meta.get("lean") or []
        if not isinstance(raw_lean, list) or not all(
                isinstance(x, dict) and set(x) == PROBLEM_LEAN_KEYS and all(isinstance(v, str) and v.strip() for v in x.values())
                and LEAN_NAME_RE.match(x["declaration"]) for x in raw_lean):
            raise _Bad("'lean' must be a list of {declaration: <Lean name>, statement: <one sentence>}")
        combos = meta.get("combinations") or []
        if not isinstance(combos, list) or not all(isinstance(x, list) and x for x in combos):
            raise _Bad("'combinations' must be a list of non-empty lists of property literals")
        raw_cells = meta.get("cells") or []
        if not isinstance(raw_cells, list) or not all(
                isinstance(x, dict) and set(x) == PROBLEM_CELL_KEYS and all(isinstance(v, str) and v for v in x.values())
                for x in raw_cells):
            raise _Bad("'cells' must be a list of {space: <space id>, property: <property id>}")
        cells = tuple((x["space"], x["property"]) for x in raw_cells)
        if len(set(cells)) != len(cells):
            raise _Bad("'cells' lists a cell twice")
        search = _str(meta, "literature_search", required=False)
        if origin == "here":
            search = search.strip() if search else DEFAULT_LITERATURE_SEARCH
        elif search is not None:
            raise _Bad("'literature_search' is for a problem of our own (origin: here); a problem from the "
                       "literature cites it in 'references'")
        c.open_problems[pid] = Problem(
            pid, _str(meta, "name"), origin, status, _str(meta, "settled_by", required=False),
            _str_list(meta, "axioms"), _str_list(meta, "studies"), _str_list(meta, "properties"),
            tuple(tuple(parse_literal(x) for x in cl) for cl in combos), _str_list(meta, "notes"),
            body, path, _references(meta),
            tuple(ProblemLean(x["declaration"], x["statement"].strip()) for x in raw_lean), cells, search)

    def profile_family(fid, meta, body, path):
        _check_keys(meta, {"initial", "fixed", "generators", "property", "seed", "realise", "status"})
        if not ID_RE.fullmatch(fid) or meta.get("status") != "lean":
            raise _Bad("expected a kebab-case profile family id and status: lean")
        initial = tuple(parse_literal(x) for x in _str_list(meta, "initial"))
        if not initial or len({p for p, _ in initial}) != len(initial):
            raise _Bad("expected a nonempty profile with distinct properties")
        for p, _ in initial:
            if p not in c.properties or not c.properties[p].lean:
                raise _Bad(f"unknown property or missing Lean definition: {p}")

        def indices(obj, key):
            raw = obj.get(key)
            if (not isinstance(raw, list) or any(type(i) is not int or not 1 <= i <= len(initial) for i in raw)
                    or len(set(raw)) != len(raw)):
                raise _Bad(f"{key} must list distinct one-based indices into initial")
            return tuple(raw)

        fixed = indices(meta, "fixed")
        entries = meta.get("generators")
        if not isinstance(entries, list) or not entries or not all(isinstance(g, dict) for g in entries):
            raise _Bad("expected a nonempty list of generators")
        generators = []
        for g in entries:
            _check_keys(g, {"changes", "lean", "axiom"})
            changes = indices(g, "changes")
            if not changes or set(changes).intersection(fixed):
                raise _Bad("each generator must change one or more non-fixed properties only")
            guard = _str(g, "axiom", required=False)
            if guard is not None:
                if guard == "zfc":
                    raise _Bad("zfc is reserved for unconditional profiles")
                a, _ = parse_literal(guard)
                if a not in c.axioms or not c.axioms[a].lean:
                    raise _Bad(f"unknown axiom or missing Lean definition: {guard}")
            generators.append(ProfileGenerator(changes, _str(g, "lean"), guard))
        c.profile_families[fid] = ProfileFamily(
            fid, initial, fixed, tuple(generators), _str(meta, "property"), _str(meta, "seed"),
            _str(meta, "realise"), body, path,
        )

    def gloss(gid, meta, body, path):
        _check_keys(meta, GLOSSARY_KEYS)
        topics = _str_list(meta, "topics")
        if not topics:
            raise _Bad("'topics' must be a non-empty list of glossary topic slugs")
        if len(set(topics)) != len(topics):
            raise _Bad("'topics' lists a topic twice")
        c.glossary[gid] = GlossaryEntry(
            gid, _str(meta, "name"), _str_list(meta, "aliases"), topics,
            _str(meta, "summary"), body, path, _references(meta),
        )

    _load_dir(root, "properties", c, prop)
    _load_dir(root, "operators", c, op)
    _load_dir(root, "axioms", c, ax)
    _load_dir(root, "profile-families", c, profile_family)
    _load_dir(root, "theorems", c, thm)
    _load_dir(root, "slices", c, sl)
    _load_dir(root, "problems", c, prob)
    _load_dir(root, GLOSSARY_DIR, c, gloss)
    _load_conditions(c)
    _load_consistency(c)
    _load_property_order(c)
    _load_property_groups(c)
    _load_space_groups(c)
    _load_highlights(c)
    _load_home(c)

    # expand rule shorthands once operators are known
    for t in c.theorems.values():
        if t.kind == "transfer" and t.rule is not None:
            arity = c.operators[t.operator].arity if t.operator in c.operators else 2
            t.clauses = expand_rule(t.rule, t.rule_property, arity)

    fdir = root / FAMILIES_DIR
    if str(fdir) in c._dirs or fdir.is_dir():
        names, dirs = _scan(fdir, c)
        for name in dirs:
            if not name.startswith("."):
                _load_family(c, fdir / name)
        for name in names:
            if name.endswith(".md") and name != "README.md":
                c.problems.append(f"{(fdir / name).relative_to(root)}: a family is a directory {FAMILIES_DIR}/<id>/ with index.md")
    sdir = root / "spaces"
    if str(sdir) in c._dirs or sdir.is_dir():
        names, dirs = _scan(sdir, c)
        for name in dirs:
            _load_space(c, sdir / name)
        for name in names:
            if name.endswith(".md") and name != "README.md":
                c.problems.append(f"{(sdir / name).relative_to(root)}: a space is a directory spaces/<id>/ with index.md")
    _set_member_types(c, c.spaces)
    if (c.root / "cardinals.yaml").exists():
        from .cardinals import direct_values, finite_profiles

        try:
            direct_values(c)
            finite_profiles(c)
        except (ValueError, yaml.YAMLError) as exc:
            c.problems.append(f"cardinals.yaml: {exc}")
    if study_manifests and any(s.sparse is not None and s.sparse.witnesses_path is not None for s in c.slices.values()):
        from .sparse_studies import ensure_sparse_manifests
        ensure_sparse_manifests(c)


def _set_member_types(c: Content, ids: Iterable[str]) -> None:
    """A member's Lean type is its family's space at the witness."""
    for sid in ids:
        sp = c.spaces[sid]
        f = c.families.get(sp.family) if sp.family else None
        if f is not None and f.lean is not None:
            module = (sp.lean or {}).get("module") or f.lean.get("module")
            sp.lean = {"type": member_type(f, sp.witness), **({"module": module} if module else {})}


def family_parameters(f: Family) -> list[str]:
    """The names of a family's parameters: those of the explicit binders ``(a b : T)`` of its Lean
    ``binders``, in order."""
    if f.lean is None:
        return []
    return [n for names in re.findall(r"\(([^():]+?)\s*:", f.lean["binders"]) for n in names.split()]


@functools.lru_cache(maxsize=256)
def _substitute_pattern(keys: tuple[str, ...]) -> re.Pattern[str]:
    return re.compile(r"(?<![\w.'])(" + "|".join(re.escape(k) for k in sorted(keys, key=len, reverse=True))
                      + r")(?![\w'])")


def substitute(expr: str, mapping: Mapping[str, str]) -> str:
    """``expr`` with each parameter name (a whole Lean identifier) replaced by its term (wrapped in
    parentheses unless it is a single identifier)."""
    if not mapping:
        return expr
    pat = _substitute_pattern(tuple(mapping))

    def wrap(t: str) -> str:
        return t if re.fullmatch(r"[\w.]+", t) else f"({t})"

    return pat.sub(lambda m: wrap(mapping[m.group(1)]), expr)


def member_type(f: Family, witness: Mapping[str, str]) -> str:
    """A member's Lean type: the family's space at the witness."""
    assert f.lean is not None
    space = f.lean["space"].strip()
    if space in witness:  # the space is a parameter itself: its term, unwrapped
        return witness[space]
    return substitute(space, witness)


def condition_closure(f: Family, conds: Iterable[str]) -> dict[str, str | None]:
    """The conditions that ``conds`` imply through the family's (Lean-checked) implications, each
    with the condition it was first reached from (None for one of ``conds``), in breadth-first
    order (so each one's parent comes before it)."""
    out: dict[str, str | None] = {}
    todo = []
    for x in conds:
        if x not in out:
            out[x] = None
            todo.append(x)
    while todo:
        x = todo.pop(0)
        fc = f.conditions.get(x)
        for y in (fc.implies if fc else ()):
            if y not in out:
                out[y] = x
                todo.append(y)
    return out


def applicable_family_values(c: Content, sid: str) -> list[FamilyValue]:
    """The values of a member's family whose conditions its hypothesis implies (in the family's
    order); empty for a space that is not a member."""
    sp = c.spaces.get(sid)
    f = c.families.get(sp.family) if (sp is not None and sp.family) else None
    if f is None:
        return []
    closure = condition_closure(f, sp.hypothesis)
    return [v for v in f.values.values() if set(v.when) <= set(closure)]


def inherited_values(c: Content, sid: str) -> dict[str, FamilyValue]:
    """The property values a member takes from its family (property -> the family value; the first
    one if several apply, which the validator reports)."""
    out: dict[str, FamilyValue] = {}
    for v in applicable_family_values(c, sid):
        if v.property is not None:
            out.setdefault(v.property, v)
    return out


def inherited_conditions(c: Content, sid: str) -> dict[str, FamilyValue]:
    """The side conditions a member has from its family (condition -> the family value)."""
    out: dict[str, FamilyValue] = {}
    for v in applicable_family_values(c, sid):
        if v.condition is not None and v.value:
            out.setdefault(v.condition, v)
    return out


def _load_family(c: Content, d: Path) -> None:
    root = c.root
    index = d / "index.md"
    fid = d.name
    if not index.is_file():
        c.problems.append(f"{_rel(d, root)}: no index.md")
        return
    try:
        meta, body = _front_matter(c, index)
        _check_keys(meta, FAMILY_KEYS)
        lean = meta.get("lean")
        if lean is not None and (not isinstance(lean, dict) or set(lean) - FAMILY_LEAN_KEYS
                                 or not all(isinstance(lean.get(k), str) and lean[k].strip()
                                            for k in ("binders", "space"))):
            raise _Bad("'lean' must be null or {binders: <Lean binders>, space: <Lean type in them>, module?}")
        raw = meta.get("conditions") or []
        if not isinstance(raw, list):
            raise _Bad("'conditions' must be a list of {id, statement, lean, implies?, implies_proof?}")
        conds: dict[str, FamilyCondition] = {}
        for e in raw:
            if not isinstance(e, dict) or set(e) - FAMILY_CONDITION_KEYS \
                    or not all(isinstance(e.get(k), str) and e[k].strip() for k in ("id", "statement", "lean")):
                raise _Bad(f"condition {e!r} must be {{id, statement, lean, implies?, implies_proof?}}")
            if not ID_RE.match(e["id"]) or e["id"] in conds:
                raise _Bad(f"condition id {e['id']!r} is not a fresh kebab-case id")
            lit = e.get("property")
            if lit is not None and (not isinstance(lit, str) or not ID_RE.match(lit.removeprefix("~"))):
                raise _Bad(f"condition {e['id']!r}: 'property' must be a property literal (<id> or ~<id>)")
            conds[e["id"]] = FamilyCondition(e["id"], e["statement"].strip(), e["lean"], _str_list(e, "implies"),
                                             _str(e, "implies_proof", required=False),
                                             None if lit is None else (lit.removeprefix("~"), not lit.startswith("~")))
        f = Family(fid, _str(meta, "name"), _str_list(meta, "aliases"), _str(meta, "parameters"), conds, lean, body,
                   index, _references(meta), subject=_space_subject(meta))
    except _Bad as exc:
        c.problems.append(f"{_rel(index, root)}: {exc}")
        return
    c.families[fid] = f
    for path in sorted(d.glob("*.md")):
        if path.name != "index.md":
            c.problems.append(f"{_rel(path, root)}: a family directory holds index.md, {VALUES_DIR}/ and "
                              f"{RESULTS_DIR}/")
    for sub in sorted(p for p in d.iterdir() if p.is_dir() and not p.name.startswith(".")):
        if sub.name not in (VALUES_DIR, RESULTS_DIR):
            c.problems.append(f"{_rel(sub, root)}: a family directory holds index.md, {VALUES_DIR}/ and "
                              f"{RESULTS_DIR}/")
    vdir = d / VALUES_DIR
    for path in sorted(vdir.glob("*.md")) if vdir.is_dir() else []:
        try:
            meta, vbody = _front_matter(c, path)
            _check_keys(meta, FAMILY_VALUE_KEYS)
            prop, cond = meta.get("property"), meta.get("condition")
            if (prop is None) == (cond is None) or not isinstance(prop or cond, str):
                raise _Bad("a family value gives exactly one of 'property' (a property id) and 'condition' (a side "
                           "condition id)")
            value = meta.get("value")
            if not isinstance(value, bool):
                raise _Bad("'value' must be true or false")
            if cond is not None and not value:
                raise _Bad("a family value of a side condition establishes it: value true")
            status, ln, proof = _status_fields(meta)
            f.values[path.stem] = FamilyValue(fid, path.stem, prop, cond, value, _str_list(meta, "when"), status, ln,
                                              proof, _sources(meta), vbody, path, _references(meta))
        except _Bad as exc:
            c.problems.append(f"{_rel(path, root)}: {exc}")
    rdir = d / RESULTS_DIR
    found: list[FamilyResult] = []
    for path in sorted(rdir.glob("*.md")) if rdir.is_dir() else []:
        try:
            meta, rbody = _front_matter(c, path)
            if "lean_proof" in meta:
                raise _Bad("a result names the declaration that proves it in 'lean' (no lean_proof)")
            _check_keys(meta, FAMILY_RESULT_KEYS)
            status, ln, _ = _status_fields(meta)
            order = meta.get("order")
            if order is not None and (not isinstance(order, int) or isinstance(order, bool)):
                raise _Bad("'order' must be an integer")
            found.append(FamilyResult(fid, path.stem, _str(meta, "name"), status, ln, _str_list(meta, "axioms"), order,
                                      _str_list(meta, "when"), _sources(meta), rbody, path, _references(meta)))
        except _Bad as exc:
            c.problems.append(f"{_rel(path, root)}: {exc}")
    found.sort(key=lambda r: (r.order is None, r.order or 0, r.id))
    f.results = {r.id: r for r in found}


def _load_home(c: Content) -> None:
    """``content/home.md``: the front page's introduction and featured items."""
    path = c.root / HOME_FILE
    if not path.is_file():
        return
    try:
        meta, body = _front_matter(c, path)
        _check_keys(meta, HOME_KEYS)
        raw = meta.get("featured") or []
        if not isinstance(raw, list):
            raise _Bad("'featured' must be a list of {link, title, blurb}")
        items = []
        for x in raw:
            if not isinstance(x, dict) or set(x) != FEATURED_KEYS:
                raise _Bad("each featured item must have exactly the fields link, title and blurb")
            if not all(isinstance(v, str) and v.strip() and "\n" not in v.strip() for v in x.values()):
                raise _Bad("a featured item's link, title and blurb are non-empty one-line strings")
            items.append(Featured(x["link"].strip(), x["title"].strip(), x["blurb"].strip()))
        c.home = Home(tuple(items), body, path)
    except _Bad as exc:
        c.problems.append(f"{HOME_FILE}: {exc}")


CONDITIONS_FILE = "conditions.yaml"


def _load_conditions(c: Content) -> None:
    """``content/conditions.yaml``: the side conditions theorems may carry."""
    path = c.root / CONDITIONS_FILE
    if not path.is_file():
        return
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    except yaml.YAMLError as exc:
        c.problems.append(f"{CONDITIONS_FILE}: not valid YAML: {exc}")
        return
    if not isinstance(raw, list):
        c.problems.append(f"{CONDITIONS_FILE}: must be a list of {{id, forms, lean}}")
        return
    for e in raw:
        if (not isinstance(e, dict) or not CONDITION_KEYS <= set(e) <= CONDITION_KEYS | CONDITION_OPTIONAL_KEYS
                or not all(isinstance(e[k], str) and e[k].strip() for k in ("id", "lean"))):
            c.problems.append(f"{CONDITIONS_FILE}: entry {e!r} must be {{id, forms, lean, implied_by?}}, with id "
                              "and lean non-empty strings")
            continue
        raw_imp = e.get("implied_by", [])
        if not isinstance(raw_imp, list) or not all(isinstance(x, str) and LITERAL_RE.match(x) for x in raw_imp) \
                or len(set(raw_imp)) != len(raw_imp):
            c.problems.append(f"{CONDITIONS_FILE}: {e.get('id')}: 'implied_by' must be a list of distinct property "
                              "literals (<property id> or ~<property id>)")
            continue
        implied_by = tuple((x.lstrip("~"), not x.startswith("~")) for x in raw_imp)
        proof = e.get("implied_by_proof")
        if (proof is None) != (not implied_by) or (proof is not None and not (isinstance(proof, str) and proof.strip())):
            c.problems.append(f"{CONDITIONS_FILE}: {e['id']}: 'implied_by_proof' (a non-empty Lean term) is required "
                              "exactly when 'implied_by' is non-empty")
            continue
        if not ID_RE.match(e["id"]) or e["id"] in c.conditions:
            c.problems.append(f"{CONDITIONS_FILE}: id {e['id']!r} is not a fresh kebab-case id")
            continue
        try:
            forms = _forms(e["forms"])
        except _Bad as exc:
            c.problems.append(f"{CONDITIONS_FILE}: {e['id']}: {exc}")
            continue
        c.conditions[e["id"]] = Condition(e["id"], forms, e["lean"], implied_by, proof)


PROPERTY_ORDER_FILE = "property-order.yaml"


def _load_property_order(c: Content) -> None:
    """``content/property-order.yaml``: the main properties in a canonical order, most basic first
    (optional; if present it lists every main property exactly once, and nothing else)."""
    path = c.root / PROPERTY_ORDER_FILE
    if not path.is_file():
        return
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    except yaml.YAMLError as exc:
        c.problems.append(f"{PROPERTY_ORDER_FILE}: not valid YAML: {exc}")
        return
    if not isinstance(raw, list) or not all(isinstance(x, str) for x in raw):
        c.problems.append(f"{PROPERTY_ORDER_FILE}: must be a list of property ids")
        return
    if len(set(raw)) != len(raw):
        c.problems.append(f"{PROPERTY_ORDER_FILE}: lists a property twice")
        return
    main = set(c.main_properties)
    if set(raw) != main:
        extra = sorted(set(raw) - main)
        missing = sorted(main - set(raw))
        c.problems.append(f"{PROPERTY_ORDER_FILE}: must list every main property exactly once, and nothing else"
                          + (f"; not main properties: {', '.join(extra)}" if extra else "")
                          + (f"; missing: {', '.join(missing)}" if missing else ""))
        return
    c.property_order = list(raw)


PROPERTY_GROUPS_FILE = "property-groups.yaml"
PROPERTY_GROUP_KEYS = frozenset({"id", "name", "properties"})
PROPERTY_GROUP_OPTIONAL_KEYS = frozenset({"diagram"})


def _load_property_groups(c: Content) -> None:
    """``content/property-groups.yaml``: named groups of main properties, for the main properties no
    study lists (optional). Each entry is ``{id, name, properties, diagram?}``; ids are kebab-case
    and distinct, names non-empty, each property a main property listed in at most one group, and
    ``diagram`` (the diagram of implications on the properties index that the group joins) a study
    id or the id of an earlier group."""
    path = c.root / PROPERTY_GROUPS_FILE
    if not path.is_file():
        return
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    except yaml.YAMLError as exc:
        c.problems.append(f"{PROPERTY_GROUPS_FILE}: not valid YAML: {exc}")
        return
    if not isinstance(raw, list):
        c.problems.append(f"{PROPERTY_GROUPS_FILE}: must be a list of {{id, name, properties}}")
        return
    seen_ids: set[str] = set()
    placed: dict[str, str] = {}
    main = c.main_properties
    for e in raw:
        if (not isinstance(e, dict) or not PROPERTY_GROUP_KEYS <= set(e)
                or not set(e) <= PROPERTY_GROUP_KEYS | PROPERTY_GROUP_OPTIONAL_KEYS
                or not isinstance(e.get("id"), str)
                or not isinstance(e.get("name"), str) or not e["name"].strip()
                or not isinstance(e.get("properties"), list) or not e["properties"]
                or not all(isinstance(x, str) for x in e["properties"])):
            c.problems.append(f"{PROPERTY_GROUPS_FILE}: entry {e!r} must be {{id, name, properties: [<property id>, "
                              "...]}} with a non-empty name and list")
            continue
        gid = e["id"]
        if not ID_RE.match(gid) or gid in seen_ids:
            c.problems.append(f"{PROPERTY_GROUPS_FILE}: group id {gid!r} is not a fresh kebab-case id")
            continue
        diagram = e.get("diagram")
        if diagram is not None and (not isinstance(diagram, str)
                                    or (diagram not in c.slices and diagram not in seen_ids)):
            c.problems.append(f"{PROPERTY_GROUPS_FILE}: {gid}: diagram {diagram!r} is neither a study nor an "
                              "earlier group")
            diagram = None
        seen_ids.add(gid)
        ok = True
        for p in e["properties"]:
            if p not in main:
                c.problems.append(f"{PROPERTY_GROUPS_FILE}: {gid}: {p!r} is not a main property")
                ok = False
            elif p in placed:
                c.problems.append(f"{PROPERTY_GROUPS_FILE}: {p} is in two groups ({placed[p]} and {gid})")
                ok = False
            else:
                placed[p] = gid
        if ok:
            c.property_groups.append(PropertyGroup(gid, e["name"].strip(), tuple(e["properties"]), diagram))


SPACE_GROUPS_FILE = "space-groups.yaml"
SPACE_GROUP_KEYS = frozenset({"id", "name", "spaces"})


def _load_space_groups(c: Content) -> None:
    """``content/space-groups.yaml`` (optional): named groups of spaces, ``{id, name, spaces}``, for
    the order of the grid's rows and the spaces index. Its form is checked here; that each entry is a
    space (not a member) or a family, listed once, is checked by :func:`validate_content`."""
    path = c.root / SPACE_GROUPS_FILE
    if not path.is_file():
        return
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    except yaml.YAMLError as exc:
        c.problems.append(f"{SPACE_GROUPS_FILE}: not valid YAML: {exc}")
        return
    if not isinstance(raw, list):
        c.problems.append(f"{SPACE_GROUPS_FILE}: must be a list of {{id, name, spaces}}")
        return
    seen: set[str] = set()
    for e in raw:
        if (not isinstance(e, dict) or set(e) != SPACE_GROUP_KEYS or not isinstance(e.get("id"), str)
                or not isinstance(e.get("name"), str) or not e["name"].strip()
                or not isinstance(e.get("spaces"), list) or not e["spaces"]
                or not all(isinstance(x, str) for x in e["spaces"])):
            c.problems.append(f"{SPACE_GROUPS_FILE}: entry {e!r} must be {{id, name, spaces: [<space or family id>, "
                              "...]}} with a non-empty name and list")
            continue
        if not ID_RE.match(e["id"]) or e["id"] in seen:
            c.problems.append(f"{SPACE_GROUPS_FILE}: group id {e['id']!r} is not a fresh kebab-case id")
            continue
        seen.add(e["id"])
        c.space_groups.append(SpaceGroup(e["id"], e["name"].strip(), tuple(e["spaces"])))


def space_group_problems(c: Content) -> list[str]:
    """What is wrong with the space groups' entries: each must be a space that is not a member of a
    family, or a family (standing for its members), and appear in at most one group."""
    out: list[str] = []
    placed: dict[str, str] = {}
    for g in c.space_groups:
        for x in g.entries:
            if x in c.spaces and c.spaces[x].family is not None:
                out.append(f"{SPACE_GROUPS_FILE}: {g.id}: {x!r} is a member of the family {c.spaces[x].family!r}: "
                           "list the family")
            elif x not in c.spaces and x not in c.families:
                out.append(f"{SPACE_GROUPS_FILE}: {g.id}: {x!r} is neither a space nor a family")
            elif x in placed:
                out.append(f"{SPACE_GROUPS_FILE}: {x} is listed twice ({placed[x]} and {g.id})")
            else:
                placed[x] = g.id
    return out


HIGHLIGHTS_FILE = "highlights.yaml"
_HIGHLIGHT_ROOT_KEYS = frozenset({"themes", "theorems", "monograph_highlights"})
_THEOREM_HIGHLIGHT_KEYS = frozenset({"theorem", "title", "blurb", "theme", "monograph", "front"})
_MONOGRAPH_HIGHLIGHT_KEYS = frozenset({"title", "blurb", "lean_role"})


def _load_highlights(c: Content) -> None:
    """``content/highlights.yaml`` (optional): curated notable theorems and monograph highlights."""
    path = c.root / HIGHLIGHTS_FILE
    if not path.is_file():
        return
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or {}
    except yaml.YAMLError as exc:
        c.problems.append(f"{HIGHLIGHTS_FILE}: not valid YAML: {exc}")
        return
    if not isinstance(raw, dict) or set(raw) - _HIGHLIGHT_ROOT_KEYS:
        c.problems.append(f"{HIGHLIGHTS_FILE}: must be a mapping with keys in {sorted(_HIGHLIGHT_ROOT_KEYS)}")
        return
    hl = Highlights()
    seen_themes: set[str] = set()
    themes_raw = raw.get("themes") or []
    if not isinstance(themes_raw, list):
        c.problems.append(f"{HIGHLIGHTS_FILE}: 'themes' must be a list")
        return
    for t in themes_raw:
        if (not isinstance(t, dict) or set(t) != {"id", "name"} or not isinstance(t.get("id"), str)
                or not isinstance(t.get("name"), str) or not t["name"].strip()):
            c.problems.append(f"{HIGHLIGHTS_FILE}: theme {t!r} must be {{id, name}}")
            continue
        if not ID_RE.match(t["id"]) or t["id"] in seen_themes:
            c.problems.append(f"{HIGHLIGHTS_FILE}: theme id {t['id']!r} is not a fresh kebab-case id")
            continue
        seen_themes.add(t["id"])
        hl.themes.append(HighlightTheme(t["id"], t["name"].strip()))

    theorems_raw = raw.get("theorems") or []
    if not isinstance(theorems_raw, list):
        c.problems.append(f"{HIGHLIGHTS_FILE}: 'theorems' must be a list")
        return
    for e in theorems_raw:
        if (not isinstance(e, dict) or set(e) - _THEOREM_HIGHLIGHT_KEYS
                or not isinstance(e.get("theorem"), str) or not e["theorem"].strip()
                or not isinstance(e.get("blurb"), str) or not e["blurb"].strip()
                or not isinstance(e.get("theme"), str) or not e["theme"].strip()):
            c.problems.append(f"{HIGHLIGHTS_FILE}: theorem entry {e!r} must specify theorem, blurb, theme")
            continue
        title = e.get("title")
        if title is not None and (not isinstance(title, str) or not title.strip()):
            c.problems.append(f"{HIGHLIGHTS_FILE}: {e['theorem']}: title must be a non-empty string")
            continue
        mono = e.get("monograph")
        if mono is not None and (not isinstance(mono, str) or not ID_RE.match(mono)):
            c.problems.append(f"{HIGHLIGHTS_FILE}: {e['theorem']}: monograph {mono!r} must be a kebab-case id")
            continue
        front = e.get("front", False)
        if not isinstance(front, bool):
            c.problems.append(f"{HIGHLIGHTS_FILE}: {e['theorem']}: front must be a boolean")
            continue
        hl.theorems.append(TheoremHighlight(
            theorem=e["theorem"].strip(),
            title=title.strip() if title is not None else None,
            blurb=e["blurb"].strip(),
            theme=e["theme"].strip(),
            monograph=mono,
            front=front,
        ))

    mh_raw = raw.get("monograph_highlights") or {}
    if not isinstance(mh_raw, dict):
        c.problems.append(f"{HIGHLIGHTS_FILE}: 'monograph_highlights' must be a mapping")
        return
    for mid, items in mh_raw.items():
        if not isinstance(mid, str) or not ID_RE.match(mid) or not isinstance(items, list):
            c.problems.append(f"{HIGHLIGHTS_FILE}: monograph_highlights key {mid!r} must map to a list")
            continue
        parsed: list[MonographHighlight] = []
        for item in items:
            if (not isinstance(item, dict) or set(item) - _MONOGRAPH_HIGHLIGHT_KEYS
                    or not isinstance(item.get("title"), str) or not item["title"].strip()
                    or not isinstance(item.get("blurb"), str) or not item["blurb"].strip()):
                c.problems.append(f"{HIGHLIGHTS_FILE}: {mid}: entry {item!r} must have title and blurb")
                continue
            role = item.get("lean_role")
            if role is not None and (not isinstance(role, str) or not ID_RE.match(role)):
                c.problems.append(f"{HIGHLIGHTS_FILE}: {mid}: lean_role {role!r} must be a kebab-case id")
                continue
            parsed.append(MonographHighlight(item["title"].strip(), item["blurb"].strip(), role))
        hl.monograph_highlights[mid] = parsed
    c.highlights = hl


def highlight_problems(c: Content) -> list[str]:
    """Validate ``content/highlights.yaml`` against loaded theorems and declared themes."""
    out: list[str] = []
    hl = c.highlights
    theme_ids = {t.id for t in hl.themes}
    seen_theorems: set[str] = set()
    for e in hl.theorems:
        if e.theorem not in c.theorems:
            out.append(f"{HIGHLIGHTS_FILE}: unknown theorem {e.theorem!r}")
        if e.theorem in seen_theorems:
            out.append(f"{HIGHLIGHTS_FILE}: theorem {e.theorem!r} listed more than once")
        seen_theorems.add(e.theorem)
        if e.theme not in theme_ids:
            out.append(f"{HIGHLIGHTS_FILE}: {e.theorem}: unknown theme {e.theme!r}")
    return out


CONSISTENCY_FILE = "consistency.yaml"


def _load_consistency(c: Content) -> None:
    """``content/consistency.yaml``: sets of axiom literals jointly consistent with ZFC."""
    path = c.root / CONSISTENCY_FILE
    if not path.is_file():
        return
    try:
        raw = safe_load_yaml(path.read_text(encoding="utf-8")) or []
    except yaml.YAMLError as exc:
        c.problems.append(f"{CONSISTENCY_FILE}: not valid YAML: {exc}")
        return
    if not isinstance(raw, list):
        c.problems.append(f"{CONSISTENCY_FILE}: must be a list of {{axioms, references, note?}}")
        return
    for e in raw:
        try:
            if not isinstance(e, dict) or set(e) - {"axioms", "references", "note"}:
                raise _Bad(f"entry {e!r} must be {{axioms: [<literal>, ...], references: [...], note?}}")
            lits = _str_list(e, "axioms")
            if len(lits) < 2:
                raise _Bad(f"entry {e!r}: a joint-consistency record lists at least two axiom literals")
            c.consistency.append(ConsistencyRecord(lits, _references(e), e.get("note")))
        except _Bad as exc:
            c.problems.append(f"{CONSISTENCY_FILE}: {exc}")


def _rel(path: Path, root: Path) -> Path:
    """``path`` relative to the content root, or, for a staged space (outside it), to the
    repository root (``staging/spaces/<id>/...``)."""
    try:
        return path.relative_to(root)
    except ValueError:
        try:
            return path.resolve().relative_to(REPO_ROOT)
        except ValueError:
            return path


#: Where spaces are prepared before they join ``content/`` (``tools/new_space.py``): one directory
#: per space, laid out exactly like ``content/spaces/<id>/``. The loader never reads it; tools that
#: report on a staged space load it on top of the content with :func:`load_staged_spaces`.
STAGING_DIR = REPO_ROOT / "staging" / "spaces"


def staging_families_dir(staging: Path | str = STAGING_DIR) -> Path:
    """Where new families are prepared: ``staging/families/<id>/``, beside the staged spaces and laid
    out like ``content/families/<id>/`` (a family joins the content with its first member)."""
    return Path(staging).parent / FAMILIES_DIR


def load_staged_spaces(c: Content, ids: Iterable[str] | None = None, staging: Path | str = STAGING_DIR) -> list[str]:
    """Load staged spaces (``staging/spaces/<id>/``, laid out like ``content/spaces/<id>/``) into
    ``c`` in place, as if they were in ``content/``: all of them, or those in ``ids``. Returns the
    ids loaded; problems go to ``c.problems`` as usual (a staged id that is already a content space
    is a problem). Derived rows are recomputed afterwards."""
    staging = Path(staging)
    wanted = None if ids is None else set(ids)
    loaded = []
    fam = staging_families_dir(staging)
    if fam.is_dir():
        # staged families (every one not already in content/), so that staged members can name them
        for d in sorted(p for p in fam.iterdir() if p.is_dir() and not p.name.startswith(".")):
            if d.name not in c.families:
                _load_family(c, d)
    if staging.is_dir():
        for d in sorted(p for p in staging.iterdir() if p.is_dir() and not p.name.startswith(".")):
            if wanted is not None and d.name not in wanted:
                continue
            if d.name in c.spaces:
                c.problems.append(f"{_rel(d, c.root)}: a staged space has the id of a space in content/")
                continue
            _load_space(c, d)
            if d.name in c.spaces:
                loaded.append(d.name)
    _set_member_types(c, loaded)
    c._rows.clear()
    c._induced = None
    return loaded


def _load_space(c: Content, d: Path) -> None:
    root = c.root
    index = d / "index.md"
    sid = d.name
    cached_scan = c._dirs.get(str(d)) if c._dirs else None
    if cached_scan is not None and c._symlink_free_root is not None:
        has_index = "index.md" in cached_scan[0] and "index.md" not in cached_scan[1]
    else:
        has_index = index.is_file()
    if not has_index:
        c.problems.append(f"{_rel(d, root)}: no index.md")
        return
    prefix = _dir_prefix(d)
    try:
        meta, body = _front_matter(c, index, prefix + "index.md")
        _check_keys(meta, SPACE_KEYS)
        cons = meta.get("construction")
        if cons == "base":
            operator, args = None, ()
        elif isinstance(cons, dict) and not set(cons) - CONSTRUCTION_KEYS:
            operator = _str(cons, "operator")
            args = _str_list(cons, "args")
        else:
            raise _Bad("'construction' must be 'base' or {operator: <id>, args: [<space id>, ...]}")
        family = _str(meta, "family", required=False)
        lean = meta.get("lean")
        if family is not None:
            # a member: its Lean type is the family's space at the witness (set by load_content)
            if lean is not None and (not isinstance(lean, dict) or set(lean) != {"module"}
                                     or not isinstance(lean["module"], str)):
                raise _Bad("a member's Lean type is the family's space at its witness: 'lean' may only give "
                           "{module: <module>} (where the witness's own Lean is)")
            witness = meta.get("witness") or {}
            proofs = meta.get("witness_proofs") or {}
            for k, v in (("witness", witness), ("witness_proofs", proofs)):
                if not isinstance(v, dict) or not all(isinstance(a, str) and isinstance(b, str) and b.strip()
                                                      for a, b in v.items()):
                    raise _Bad(f"{k!r} must be a mapping of names to Lean terms")
            if "hypothesis" not in meta:
                raise _Bad("a member states its 'hypothesis' (a list of the family's conditions; [] for none)")
            hypothesis = _str_list(meta, "hypothesis")
        else:
            for k in ("hypothesis", "witness", "witness_proofs", "example", "order", "hypothesis_phrase",
                      "example_name"):
                if k in meta:
                    raise _Bad(f"{k!r} is for a member of a family (give 'family')")
            witness, proofs, hypothesis = {}, {}, ()
            if lean is not None:
                if not isinstance(lean, dict) or set(lean) - SPACE_LEAN_KEYS or not isinstance(lean.get("type"), str):
                    raise _Bad("'lean' must be null or {type: <Lean type>, module: <module>}")
        conds: dict[str, SpaceCondition] = {}
        raw_conds = meta.get("conditions") or []
        if not isinstance(raw_conds, list):
            raise _Bad("'conditions' must be a list of {condition, status, lean?, lean_proof?}")
        for e in raw_conds:
            if not isinstance(e, dict) or set(e) - SPACE_CONDITION_KEYS or not isinstance(e.get("condition"), str):
                raise _Bad(f"condition entry {e!r} must be {{condition: <id>, status, lean?, lean_proof?}}")
            st, ln, pf = _status_fields(e)
            conds[e["condition"]] = SpaceCondition(e["condition"], st, ln, pf)
        sp = Space(sid, _str(meta, "name"), _str_list(meta, "aliases"), _mapping(meta, "cross_ids", SPACE_XIDS),
                   operator, args, _str_list(meta, "requires"), lean, body, index,
                   references=_references(meta), conditions=conds, subject=_space_subject(meta),
                   family=family, hypothesis=hypothesis, witness=dict(witness), witness_proofs=dict(proofs),
                   example=_str(meta, "example", required=False), order=_member_order(meta),
                   hypothesis_phrase=_str(meta, "hypothesis_phrase", required=False),
                   example_name=_str(meta, "example_name", required=False))
    except _Bad as exc:
        c.problems.append(f"{_rel(index, root)}: {exc}")
        return
    c.spaces[sid] = sp
    names, dirs = cached_scan if cached_scan is not None else _scan(d, c)
    for name in names:
        if not name.endswith(".md") or name == "index.md":
            continue
        path, pid = d / name, _md_stem(name)
        try:
            meta, vbody = _front_matter(c, path, prefix + name)
            _check_keys(meta, VALUE_KEYS)
            value = meta.get("value")
            if isinstance(value, bool):
                value = "true" if value else "false"
            if value not in VALUES:
                raise _Bad(f"'value' must be one of {', '.join(VALUES)}")
            cases = []
            raw_cases = meta.get("cases")
            if value == "independent":
                if not isinstance(raw_cases, list) or len(raw_cases) < 2:
                    raise _Bad("an independent value lists at least two 'cases'")
                for cs in raw_cases:
                    if not isinstance(cs, dict) or set(cs) - CASE_KEYS or not isinstance(cs.get("value"), bool):
                        raise _Bad("each case is {axioms: [<axiom literal>, ...], value: true|false, status, "
                                   "lean?, lean_proof?}")
                    cst, clean, cproof = _status_fields(cs)
                    cases.append(Case(_str_list(cs, "axioms"), cs["value"], cst, clean, cproof))
                for k in ("status", "lean", "lean_proof"):
                    if k in meta:
                        raise _Bad(f"an independent value has no {k!r} of its own: each case carries its "
                                   "status (and lean)")
            elif raw_cases is not None:
                raise _Bad("'cases' only goes with value: independent")
            problem = meta.get("problem")
            if problem is not None and (value != "unknown" or not isinstance(problem, str) or not problem):
                raise _Bad("'problem' goes only with value: unknown, and names the open problem (its id) "
                           "that asks the cell")
            status, lean, proof = _status_fields(meta)
            if value == "independent":
                # The value is as verified as its weakest case (None if some case has a bad status).
                sts = [cs.status for cs in cases]
                status = weakest(sts) if all(x in STATUS_RANK for x in sts) else None
            sp.values[pid] = Value(sid, pid, value, tuple(cases), status, lean, proof, _sources(meta),
                                         vbody, path, _references(meta), problem)
        except _Bad as exc:
            c.problems.append(f"{_rel(path, root)}: {exc}")
    for name in dirs:
        if name != RESULTS_DIR and not name.startswith("."):
            c.problems.append(f"{_rel(d / name, root)}: a space directory holds only value files and {RESULTS_DIR}/")
    if RESULTS_DIR in dirs:
        _load_results(c, sp, d / RESULTS_DIR, f"{prefix}{RESULTS_DIR}/")


def _load_results(c: Content, sp: Space, d: Path, prefix: str) -> None:
    """``spaces/<id>/results/*.md`` (``d``, a directory, and :func:`_dir_prefix` of it): the
    results about the space, in page order."""
    found: list[SpaceResult] = []
    names, dirs = _scan(d, c)
    for name in names:
        if name.startswith("."):
            continue
        path = d / name
        if name in dirs or not name.endswith(".md"):
            c.problems.append(f"{_rel(path, c.root)}: {RESULTS_DIR}/ holds only result files <id>.md")
            continue
        try:
            meta, body = _front_matter(c, path, prefix + name)
            if "lean_proof" in meta:
                raise _Bad("a result names the declaration that proves it in 'lean' (no lean_proof)")
            _check_keys(meta, RESULT_KEYS)
            status, lean, _ = _status_fields(meta)
            order = meta.get("order")
            if order is not None and (not isinstance(order, int) or isinstance(order, bool)):
                raise _Bad("'order' must be an integer")
            found.append(SpaceResult(sp.id, _md_stem(name), _str(meta, "name"), status, lean, _str_list(meta, "axioms"),
                                     order, _sources(meta), body, path, _references(meta)))
        except _Bad as exc:
            c.problems.append(f"{_rel(path, c.root)}: {exc}")
    found.sort(key=lambda r: (r.order is None, r.order or 0, r.id))
    sp.results = {r.id: r for r in found}


# ---------------------------------------------------------------------------
# Unit propagation with derivations


@compact
@dataclass(frozen=True, slots=True)
class Derivation:
    """How a value was obtained: asserted (``theorem`` None) or by a theorem from premises."""

    value: bool
    status: str
    theorem: str | None = None
    premises: tuple[tuple[str, str, bool], ...] = ()  # (subject, property, value)
    recorded: bool = False  # asserted in a value file of the subject
    #: for a case of an independent value that applies under the given axioms: the case's axioms
    case: tuple[str, ...] | None = None
    #: for a member of a family: the family value (``<family>/<id>``) the value is taken from
    family: str | None = None

    @property
    def asserted(self) -> bool:
        return self.theorem is None


#: for the Rust kernel, which makes derivations without calling the constructor: the names of
#: the fields (value, status, theorem and premises first) and the values of the others
_DERIVATION_FIELDS = ([f.name for f in fields(Derivation)],
                      [f.default for f in fields(Derivation)[4:]])
assert _DERIVATION_FIELDS[0][:4] == ["value", "status", "theorem", "premises"]


class RowCache(dict):
    """The derived rows of a content: of its spaces, keyed ``(space, axioms, induced)``, and of
    expressions, keyed ``(expression, axioms, "expression")``.

    A row of an expression can always be derived again, and there may be thousands of them (one
    for every example of every study), so :meth:`trim_expressions` drops all but the most recently
    stored; with ``max_expressions`` set, storing a row trims the cache when it holds twice that
    many. Rows of spaces are kept."""

    max_expressions: int | None = None
    _expressions = 0  # how many rows of expressions it holds

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)
        self._expressions = sum(1 for k in self if _expression_key(k))

    def __setitem__(self, key, row) -> None:
        if _expression_key(key) and key not in self:
            limit = self.max_expressions
            if limit is not None and self._expressions >= 2 * limit:
                self.trim_expressions(limit)
            self._expressions += 1
        super().__setitem__(key, row)

    def __delitem__(self, key) -> None:
        super().__delitem__(key)
        if _expression_key(key):
            self._expressions -= 1

    def update(self, *args, **kwargs) -> None:
        if len(args) == 1 and not kwargs and isinstance(args[0], RowCache):
            other = args[0]
            if not self:
                super().update(other)
                self._expressions = other._expressions
                return
            if other._expressions == 0:
                super().update(other)
                return
        super().update(*args, **kwargs)
        self._expressions = sum(1 for k in self if _expression_key(k))

    def clear(self) -> None:
        super().clear()
        self._expressions = 0
        self.__dict__.pop("memo", None)  # (what the rows were derived with: content._row_memo)

    def trim_expressions(self, keep: int = 0) -> None:
        """Drop the rows of expressions, except the ``keep`` most recently stored."""
        keys = [k for k in self if _expression_key(k)]
        for k in keys[:max(0, len(keys) - keep)]:
            del self[k]


_SENTINEL = object()


class _OverlayRowCache(RowCache):
    """Read-through overlay over a parent ``_RowCache``: writes stay local and never copy or
    mutate the parent cache (used by ``catalogue_recipes.with_carriers``)."""

    def __init__(self, parent: Mapping[Any, Any]):
        super().__init__()
        self._parent = parent

    def __contains__(self, key: object) -> bool:
        return super().__contains__(key) or key in self._parent

    def __getitem__(self, key: Any) -> Any:
        try:
            return super().__getitem__(key)
        except KeyError:
            return self._parent[key]

    def get(self, key: Any, default: Any = None) -> Any:
        hit = super().get(key, _SENTINEL)
        if hit is not _SENTINEL:
            return hit
        return self._parent.get(key, default)

    def __bool__(self) -> bool:
        return super().__len__() > 0 or bool(self._parent)

    def clear_local(self) -> None:
        super().clear()


def _expression_key(key) -> bool:
    return isinstance(key, tuple) and len(key) == 3 and key[2] == "expression"


#: Cached property-index lists for ``Row.known_each`` keyed by ``(id(prop_index), props_tuple)``.
_KNOWN_EACH_IDX: dict[tuple[int, tuple[str, ...]], list[int | None]] = {}


@dataclass
class Row:
    """Derived values of one subject (a space id or an expression), with derivations.

    A row the Rust kernel derived makes its derivations when ``derivations`` is first read
    (until then it holds the kernel's result, ``_native``): a build derives thousands of rows
    of which it asks a few values each (:meth:`known`, :meth:`get`, :meth:`theorems`), or which
    are only the premises of other rows."""

    subject: str
    derivations: dict[str, Derivation] = field(default_factory=dict)
    contradictions: list[str] = field(default_factory=list)

    @classmethod
    def _of_native(cls, subject: str, given: dict[str, Derivation], result: Any, prop_index: Mapping[str, int],
                   table: Any) -> Row:
        """The row of the kernel's ``result`` (``Grounding.row_result``), whose facts about the
        subject are ``given``; ``prop_index`` numbers the properties of ``table``, its table."""
        row = cls.__new__(cls)
        row.subject = subject
        row.contradictions = []
        row._native = (given, result, prop_index, table)
        return row

    def __getattr__(self, name: str):
        # (reached only for an attribute the row lacks: the derivations not made yet)
        if name == "derivations":
            native = self.__dict__.get("_native")
            if native is not None:
                derivations = dict(native[0])
                native[1].fill(derivations, Derivation, STATUSES, _DERIVATION_FIELDS)
                self.derivations = derivations
                return derivations
        raise AttributeError(name)

    def __getstate__(self) -> dict:
        return {"subject": self.subject, "derivations": self.derivations, "contradictions": self.contradictions}

    def _renamed(self, subject: str) -> Row:
        """This row under another name for its subject, as an argument of :func:`_combine`
        (which reads it only): the derivations are shared."""
        row = Row.__new__(Row)
        row.subject = subject
        row.contradictions = []
        state = self.__dict__
        if "_native" in state:
            row._native = state["_native"]
        if "derivations" in state:
            row.derivations = state["derivations"]
        return row

    @property
    def values(self) -> dict[str, bool]:
        state = self.__dict__
        derivations = state.get("derivations")
        if derivations is not None:
            return {p: d.value for p, d in derivations.items()}
        given, result, _, _ = state["_native"]
        out = {p: d.value for p, d in given.items()}
        out.update(result.min_status_values(-128))
        return out

    def get(self, prop: str) -> bool | None:
        known = self.known(prop)
        return None if known is None else known[0]

    def derivation(self, prop: str) -> Derivation | None:
        """The :class:`Derivation` of ``prop`` in this row, or None, without materializing all
        other derivations of a lazy native row."""
        state = self.__dict__
        derivations = state.get("derivations")
        if derivations is not None:
            return derivations.get(prop)
        given, result, prop_index, _ = state["_native"]
        i = prop_index.get(prop)
        if i is not None and result.at(i) is not None:
            d = result.derivation_at(i, Derivation, STATUSES, _DERIVATION_FIELDS)
            if d is not None:
                return d
        return given.get(prop)

    def known(self, prop: str) -> tuple[bool, str] | None:
        """The value of ``prop`` and its status, None if the row gives it none (what its
        derivation says, without making the derivations)."""
        state = self.__dict__
        derivations = state.get("derivations")
        if derivations is None:
            derivations, result, prop_index, _ = state["_native"]
            if (i := prop_index.get(prop)) is not None and (x := result.at(i)) is not None:
                return bool(x & 1), STATUSES[x >> 1]
        d = derivations.get(prop)
        return None if d is None else (d.value, d.status)

    def known_each(self, props: Sequence[str]) -> list[tuple[bool, str] | None]:
        """:meth:`known` of each of ``props``."""
        state = self.__dict__
        derivations = state.get("derivations")
        if derivations is None:
            given, result, prop_index, _ = state["_native"]
            idx_key = (id(prop_index), props if type(props) is tuple else tuple(props))
            indices = _KNOWN_EACH_IDX.get(idx_key)
            if indices is None:
                indices = [prop_index.get(p) for p in props]
                if len(_KNOWN_EACH_IDX) >= 64:
                    _KNOWN_EACH_IDX.clear()
                _KNOWN_EACH_IDX[idx_key] = indices
            raw = result.at_each(indices)
            if not given:
                return [None if x is None else (bool(x & 1), STATUSES[x >> 1]) for x in raw]
            out: list[tuple[bool, str] | None] = []
            for p, x in zip(props, raw):
                if x is not None:
                    out.append((bool(x & 1), STATUSES[x >> 1]))
                else:
                    d = given.get(p)
                    out.append(None if d is None else (d.value, d.status))
            return out
        return [None if (d := derivations.get(p)) is None else (d.value, d.status) for p in props]

    def frontier_mask(
        self,
        props: Sequence[str],
        prop_to_idx: Mapping[str, int],
        min_rank: int,
        reject_below: bool = False,
    ) -> int | None:
        """Pack known values for ``props`` into a 2-bit-per-property integer mask
        (bit ``2*i + (0 if val else 1)``) using ``RowResult.frontier_mask`` when available."""
        state = self.__dict__
        derivations = state.get("derivations")
        if derivations is None:
            given, result, prop_index, _ = state["_native"]
            idx_key = (id(prop_index), props if type(props) is tuple else tuple(props))
            indices = _KNOWN_EACH_IDX.get(idx_key)
            if indices is None:
                indices = [prop_index.get(p) for p in props]
                if len(_KNOWN_EACH_IDX) >= 64:
                    _KNOWN_EACH_IDX.clear()
                _KNOWN_EACH_IDX[idx_key] = indices
            fn = getattr(result, "frontier_mask", None)
            if fn is not None:
                raw = fn(indices, min_rank, reject_below)
                if raw is None:
                    return None
                mask = int.from_bytes(raw, "little")
                if given:
                    for p, d in given.items():
                        pi = prop_to_idx.get(p)
                        if pi is None:
                            continue
                        ni = prop_index.get(p)
                        if ni is not None and result.at(ni) is not None:
                            continue
                        if STATUS_RANK[d.status] < min_rank:
                            if reject_below:
                                return None
                            continue
                        mask |= 1 << (2 * pi + (0 if d.value else 1))
                return mask
        mask = 0
        for i, kv in enumerate(self.known_each(props)):
            if kv is not None:
                if STATUS_RANK[kv[1]] < min_rank:
                    if reject_below:
                        return None
                    continue
                mask |= 1 << (2 * i + (0 if kv[0] else 1))
        return mask

    def theorems(self) -> set[str | None]:
        """The theorems of the row's derivations (with None, if a value is asserted)."""
        state = self.__dict__
        derivations = state.get("derivations")
        if derivations is None:
            given, result, _, _ = state["_native"]
            return {d.theorem for d in given.values()}.union(result.theorems())
        return {d.theorem for d in derivations.values()}

    def derived_theorems(self) -> frozenset[str]:
        """The theorems of the row's derived values, for a row whose derivations are not changed
        (the set is kept)."""
        state = self.__dict__
        held = state.get("_theorems")
        if held is None:
            held = self._theorems = frozenset(t for t in self.theorems() if t)
        return held

def theorem_bits(rows: Sequence[Row]) -> tuple[bytes, Any] | None:
    """The theorems of the derivations of ``rows`` as ``(bits, table)``, for rows the Rust kernel
    derived from one table and that were given no fact: the kernel's set of bits
    (``RowResult.theorem_bits``, the same for the same theorems) and the table, whose
    ``theorem_ids`` gives their ids, sorted. None for any other rows (see
    :meth:`Row.derived_theorems`)."""
    results = []
    table = None
    for row in rows:
        native = row.__dict__.get("_native")
        if native is None or native[0] or (table is not None and native[3] is not table):
            return None
        table = native[3]
        results.append(native[1])
    if not results or not NATIVE_GRID:
        return None
    return results[0].theorem_bits(results[1:]), table


def weakest(statuses: Iterable[str]) -> str:
    return min(statuses, key=STATUS_RANK.__getitem__, default="lean")


GroundClause = tuple[str, str, tuple[tuple[str, str, bool], ...]]  # (theorem id, status, literals)


def chain_resolvent(c: Content, theorem_ids: Sequence[str]) -> frozenset[Literal]:
    """The assignment a chain of implications rules out, by linear resolution in the given order.

    Each implication rules out an assignment (:meth:`Theorem.forbidden`). Starting from the
    first, each next implication must clash with what has been obtained so far on exactly one
    property (the *pivot*: one side requires it, the other forbids it); the pivot is dropped and
    the rest is merged. So "first countable => Fréchet-Urysohn", "Fréchet-Urysohn => sequential",
    "sequential and countably compact => sequentially compact" rule out together "first
    countable, countably compact, not sequentially compact". Raises ValueError if the ids do not
    form such a chain: fewer than two, repeated, not unconditional implications, a step with no
    pivot or several, or a result requiring and forbidding the same property."""
    ids = list(theorem_ids)
    if len(ids) < 2:
        raise ValueError("a chain has at least two theorems")
    if len(set(ids)) != len(ids):
        raise ValueError("a theorem occurs twice")
    for tid in ids:
        t = c.theorems.get(tid)
        if t is None:
            raise ValueError(f"unknown theorem {tid!r}")
        if t.kind != "implication":
            raise ValueError(f"{tid} is not an implication")
        if not t.unconditional:
            raise ValueError(f"{tid} has side conditions, so it is not a clause about every space")
    acc = dict(c.theorems[ids[0]].forbidden())
    for tid in ids[1:]:
        step = dict(c.theorems[tid].forbidden())
        pivots = [p for p, v in step.items() if p in acc and acc[p] != v]
        if len(pivots) != 1:
            raise ValueError(f"{tid} must clash with the chain so far on exactly one property "
                             f"(found {', '.join(pivots) or 'none'})")
        (pivot,) = pivots
        del acc[pivot]
        for p, v in step.items():
            if p != pivot:
                acc[p] = v
    return frozenset(acc.items())


def propagate(facts: Mapping[tuple[str, str], Derivation], clauses: Sequence[GroundClause],
              secondary: Iterable[str] = (), order: Sequence[str] = (),
              deferred: Iterable[str] = ()) -> tuple[dict, list[str]]:
    """Unit propagation over ground clauses (disjunctions of (subject, property, value)).

    Which values are derived, and the contradictions, come from plain unit propagation
    (:func:`_unit_propagate`). Each derived value then gets its preferred derivation
    (:func:`_preferred_derivations`): the best status any derivation achieves, then the shallowest
    derivation with that status, except that a theorem in ``deferred`` (the clauses a
    characterisation induces) gives a value only where the content's own theorems give none at
    that status, then a last step with
    fewest premises about ``secondary`` properties, then fewest premises, then premises earliest in ``order`` (the canonical order of
    properties, most basic first; properties it does not list come after, all alike), then the
    theorem id. The facts are kept as given."""
    occurs = _occurrences(clauses)
    known, problems = _unit_propagate(facts, clauses, occurs)
    best = _preferred_derivations(facts, clauses, known, frozenset(secondary), tuple(order), frozenset(deferred),
                                  occurs)
    return {k: best.get(k, d) for k, d in known.items()}, problems


def _occurrences(clauses: Sequence[GroundClause]) -> dict[tuple[str, str], list[tuple[int, bool]]]:
    """Where each (subject, property) occurs: (clause index, value of the literal), in clause order
    (a clause that repeats a literal is listed once per occurrence)."""
    occurs: dict[tuple[str, str], list[tuple[int, bool]]] = {}
    get = occurs.get
    for j, (_, _, lits) in enumerate(clauses):
        for s, p, v in lits:
            k = (s, p)
            at = get(k)
            if at is None:
                occurs[k] = [(j, v)]
            else:
                at.append((j, v))
    return occurs


def _occurrences_split(
    clauses: Sequence[GroundClause],
) -> tuple[dict[tuple[str, str], list[int]], dict[tuple[str, str], list[int]]]:
    """Where each (subject, property) occurs positively vs negatively: clause indices in order."""
    pos: dict[tuple[str, str], list[int]] = {}
    neg: dict[tuple[str, str], list[int]] = {}
    pget, nget = pos.get, neg.get
    for j, (_, _, lits) in enumerate(clauses):
        for s, p, v in lits:
            k = (s, p)
            if v:
                at = pget(k)
                if at is None:
                    pos[k] = [j]
                else:
                    at.append(j)
            else:
                at = nget(k)
                if at is None:
                    neg[k] = [j]
                else:
                    at.append(j)
    return pos, neg


def _preferred_derivations(facts: Mapping[tuple[str, str], Derivation], clauses: Sequence[GroundClause],
                           target: Mapping[tuple[str, str], Derivation],
                           secondary: frozenset[str],
                           order: tuple[str, ...] = (),
                           deferred: frozenset[str] = frozenset(),
                           occurs: Mapping[tuple[str, str], Sequence[tuple[int, bool]]] | None = None,
                           *,
                           clause_lens: Sequence[int] | None = None,
                           phase_blocked: Mapping[tuple[str, int], list[bool]] | None = None,
                           phase_overrides: tuple[dict[int, GroundClause], list[int]] | None = None,
                           position: Mapping[str, int] | None = None,
                           subj_of: Mapping[str, str] | None = None,
                           occurs_split: tuple[Mapping[tuple[str, str], Sequence[int]],
                                               Mapping[tuple[str, str], Sequence[int]]] | None = None,
                           unit_init: Sequence[int] | None = None,
                           ) -> dict[tuple[str, str], Derivation]:
    """A preferred derivation of each value of ``target`` (the result of unit propagation).

    The statuses are taken from best to worst. At each status, propagation uses only the facts and
    clauses at least that good (and the values already obtained), and assigns values in order of
    depth (a fact has depth 0, a derived value one more than its deepest premise), so a value is
    obtained first at the best status any of its derivations has, by a derivation of least depth
    among those with that status. The ``deferred`` clauses (those a characterisation induces) are
    used only for values that the other clauses do not give at that status: at each status,
    propagation first runs without them, and only then with them. Among the steps of that depth
    that can assign a value it takes the least by (whether the theorem is ``deferred``, premises
    about secondary properties, premises, the premises' properties ranked by ``order`` and sorted,
    theorem id, premises). Only values of ``target`` are assigned, so a
    contradictory set of clauses cannot lead elsewhere.

    (Equivalently: at each status, rounds that each scan every usable clause for the steps it
    allows and assign the shallowest. A clause allows a step only while every value it mentions but
    one is assigned, contrary to it, at a good enough status; ``occurs``
    (:func:`_occurrences` of ``clauses``) keeps count of that, so that a round looks only at the
    clauses whose values have just been assigned. The steps, and so the choices, are those of the
    full scans; values are assigned in the order a scan would first meet them.)"""
    if occurs_split is None and occurs is None:
        occurs_split = _occurrences_split(clauses)
    if position is None:
        position = {p: i for i, p in enumerate(order)}
    n_pos = len(position)
    pos_get = position.get
    if clause_lens is None:
        clause_lens = [len(cl[2]) for cl in clauses]
    if unit_init is None:
        unit_init = [j for j, u in enumerate(clause_lens) if u == 1]

    occ_pos = occurs_split[0] if occurs_split is not None else None
    occ_neg = occurs_split[1] if occurs_split is not None else None
    occ_pos_get = occ_pos.get if occ_pos is not None else None
    occ_neg_get = occ_neg.get if occ_neg is not None else None
    rank_get = STATUS_RANK.get
    restated_ov, absent_ov = phase_overrides if phase_overrides is not None else (None, None)

    known: dict[tuple[str, str], Derivation] = dict(facts)
    depth: dict[tuple[str, str], int] = {k: 0 for k in facts}
    for level, phase in [(lv, ph) for lv in sorted(STATUS_RANK, key=lambda s: -STATUS_RANK[s]) for ph in (0, 1)]:
        # Values are assigned once, in preference order. Later phases cannot improve a
        # chosen derivation, so there is nothing left to scan when all targets are known.
        if len(known) == len(target):
            return known
        if phase and not deferred:
            continue
        # phase 0 uses only the content's own theorems; phase 1 adds the deferred clauses, so a
        # value is derived by a deferred clause only where nothing else derives it at this status
        threshold = STATUS_RANK[level]
        # per clause: its literals without a value, and whether it is blocked (a literal true, or
        # one with a value below this status)
        unknown = list(clause_lens)
        if phase_blocked is not None:
            blocked = list(phase_blocked[(level, phase)])
            if restated_ov:
                ranks = STATUS_RANK
                if phase:
                    for j, clause in restated_ov.items():
                        st = clause[1]
                        blocked[j] = not (st in ranks and ranks[st] >= threshold)
                else:
                    for j, clause in restated_ov.items():
                        st = clause[1]
                        blocked[j] = not (st in ranks and ranks[st] >= threshold and clause[0] not in deferred)
            if absent_ov:
                for j in absent_ov:
                    blocked[j] = True
        else:
            blocked = [
                not (cl[1] in STATUS_RANK and STATUS_RANK[cl[1]] >= threshold and (phase or cl[0] not in deferred))
                for cl in clauses
            ]
        init_ready: list[int] = list(unit_init)
        init_append = init_ready.append
        if occ_pos_get is not None:
            for k, d in known.items():
                if rank_get(d.status, -1) < threshold:
                    for j in occ_pos_get(k, ()):
                        blocked[j] = True
                    for j in occ_neg_get(k, ()):
                        blocked[j] = True
                elif d.value:
                    for j in occ_pos_get(k, ()):
                        blocked[j] = True
                    for j in occ_neg_get(k, ()):
                        if not blocked[j]:
                            u = unknown[j] - 1
                            unknown[j] = u
                            if u == 1:
                                init_append(j)
                else:
                    for j in occ_neg_get(k, ()):
                        blocked[j] = True
                    for j in occ_pos_get(k, ()):
                        if not blocked[j]:
                            u = unknown[j] - 1
                            unknown[j] = u
                            if u == 1:
                                init_append(j)
        else:
            for k, d in known.items():
                low = rank_get(d.status, -1) < threshold
                for j, v in occurs.get(k, ()):
                    if not blocked[j]:
                        if low or d.value == v:
                            blocked[j] = True
                        else:
                            u = unknown[j] - 1
                            unknown[j] = u
                            if u == 1:
                                init_append(j)
        # for each value some step can assign: the least (key, clause index) with its derivation,
        # and the first clause giving such a step
        best: dict[tuple[str, str], tuple[tuple, int, Derivation]] = {}
        first: dict[tuple[str, str], int] = {}

        def consider(j: int) -> None:
            """Clause ``j`` has one literal without a value and is not blocked: record its step."""
            tid, status, lits = clauses[j]
            n_lits = len(lits)
            if n_lits == 2:
                s0, p0, v0 = lits[0]
                s1, p1, v1 = lits[1]
                k0 = (s0, p0)
                if k0 not in known:
                    k = k0
                    target_v = v0
                    ps, pp, pv = s1, p1, not v1
                    pk = (s1, p1)
                else:
                    k = (s1, p1)
                    target_v = v1
                    ps, pp, pv = s0, p0, not v0
                    pk = k0
                t = target.get(k)
                if t is None or t.value != target_v:
                    return
                if k not in first or j < first[k]:
                    first[k] = j
                dp = 1 + depth[pk]
                old = best.get(k)
                is_def = tid in deferred
                n_sec = 1 if pp in secondary else 0
                pos_p = pos_get(pp, n_pos)
                if old is not None:
                    old_key = old[0]
                    if dp > old_key[0]:
                        return
                    if dp == old_key[0]:
                        if is_def > old_key[1]:
                            return
                        if is_def == old_key[1]:
                            if n_sec > old_key[2]:
                                return
                            if n_sec == old_key[2]:
                                if 1 > old_key[3]:
                                    return
                                if 1 == old_key[3]:
                                    old_pos0 = old_key[4][0]
                                    if pos_p > old_pos0:
                                        return
                                    if pos_p == old_pos0 and tid > old_key[5]:
                                        return
                premises = ((subj_of[ps], pp, pv),) if subj_of is not None else ((ps, pp, pv),)
                key = (dp, is_def, n_sec, 1, (pos_p,), tid, premises)
                if old is None or key < old[0] or (key == old[0] and j < old[1]):
                    p_st = known[pk].status
                    st = status if rank_get(status, -1) <= rank_get(p_st, -1) else p_st
                    best[k] = (key, j, Derivation(target_v, st, tid, premises))
                return
            target_s = ""
            target_p = ""
            target_v = False
            max_dp = 0
            n_sec = 0
            for s, p, v in lits:
                lk = (s, p)
                if lk not in known:
                    target_s, target_p, target_v = s, p, v
                else:
                    d_lk = depth[lk]
                    if d_lk > max_dp:
                        max_dp = d_lk
                    if p in secondary:
                        n_sec += 1
            k = (target_s, target_p)
            t = target.get(k)
            if t is None or t.value != target_v:
                return
            if k not in first or j < first[k]:
                first[k] = j
            dp = 1 + max_dp
            old = best.get(k)
            is_def = tid in deferred
            n_prem = n_lits - 1
            if old is not None:
                old_key = old[0]
                if dp > old_key[0]:
                    return  # a shallower step is known: this key is greater
                if dp == old_key[0]:
                    if is_def > old_key[1]:
                        return
                    if is_def == old_key[1]:
                        if n_sec > old_key[2]:
                            return
                        if n_sec == old_key[2] and n_prem > old_key[3]:
                            return
            raw_premises = tuple([(a, b, not w) for a, b, w in lits if (a, b, w) != (target_s, target_p, target_v)])
            if n_prem == 2:
                pa = pos_get(raw_premises[0][1], n_pos)
                pb = pos_get(raw_premises[1][1], n_pos)
                pos_tup = (pa, pb) if pa <= pb else (pb, pa)
            elif n_prem == 0:
                pos_tup = ()
            elif n_prem == 1:
                pos_tup = (pos_get(raw_premises[0][1], n_pos),)
            else:
                pos_tup = tuple(sorted([pos_get(b, n_pos) for _, b, _ in raw_premises]))
            if old is not None:
                old_key = old[0]
                if dp == old_key[0] and is_def == old_key[1] and n_sec == old_key[2] and n_prem == old_key[3]:
                    if pos_tup > old_key[4]:
                        return
                    if pos_tup == old_key[4] and tid > old_key[5]:
                        return
            premises = (
                tuple([(subj_of[a], b, w) for a, b, w in raw_premises])
                if subj_of is not None else raw_premises
            )
            key = (dp, is_def, n_sec, n_prem, pos_tup, tid, premises)
            if old is None or key < old[0] or (key == old[0] and j < old[1]):
                st = status
                st_r = rank_get(st, -1)
                for a, b, _ in raw_premises:
                    pst = known[(a, b)].status
                    pr = rank_get(pst, -1)
                    if pr < st_r:
                        st = pst
                        st_r = pr
                best[k] = (key, j, Derivation(target_v, st, tid, premises))

        for j in init_ready:
            if not blocked[j] and unknown[j] == 1:
                consider(j)
        while True:
            if len(known) == len(target):
                return known
            if not best:
                break
            least = min(key[0] for key, _, _ in best.values())
            # in the order a scan of the clauses would first meet each value
            chosen = sorted((first[k], k) for k, (key, _, _) in best.items() if key[0] == least)
            ready: list[int] = []
            ready_append = ready.append
            if occ_pos_get is not None:
                for _, k in chosen:
                    _, _, d = best.pop(k)
                    del first[k]
                    known[k] = d
                    depth[k] = least
                    if rank_get(d.status, -1) < threshold:
                        for j in occ_pos_get(k, ()):
                            blocked[j] = True
                        for j in occ_neg_get(k, ()):
                            blocked[j] = True
                    elif d.value:
                        for j in occ_pos_get(k, ()):
                            blocked[j] = True
                        for j in occ_neg_get(k, ()):
                            if not blocked[j]:
                                u = unknown[j] - 1
                                unknown[j] = u
                                if u == 1:
                                    ready_append(j)
                    else:
                        for j in occ_neg_get(k, ()):
                            blocked[j] = True
                        for j in occ_pos_get(k, ()):
                            if not blocked[j]:
                                u = unknown[j] - 1
                                unknown[j] = u
                                if u == 1:
                                    ready_append(j)
            else:
                for _, k in chosen:
                    _, _, d = best.pop(k)
                    del first[k]
                    known[k] = d
                    depth[k] = least
                    low = rank_get(d.status, -1) < threshold
                    for j, v in occurs.get(k, ()):
                        if not blocked[j]:
                            if low or d.value == v:
                                blocked[j] = True
                            else:
                                u = unknown[j] - 1
                                unknown[j] = u
                                if u == 1:
                                    ready_append(j)
            for j in ready:
                if not blocked[j] and unknown[j] == 1:
                    consider(j)
    return known


def _unit_propagate(facts: Mapping[tuple[str, str], Derivation], clauses: Sequence[GroundClause],
                    occurs: Mapping[tuple[str, str], Sequence[tuple[int, bool]]] | None = None,
                    *,
                    clause_lens: Sequence[int] | None = None,
                    subj_of: Mapping[str, str] | None = None,
                    packed_lits: Sequence[tuple[tuple[tuple[str, str], bool], ...]] | None = None,
                    occurs_split: tuple[Mapping[tuple[str, str], Sequence[int]],
                                        Mapping[tuple[str, str], Sequence[int]]] | None = None,
                    unit_init: Sequence[int] | None = None,
                    ) -> tuple[dict, list[str]]:
    """Plain unit propagation in clause order: the derived values and the violated clauses.

    This is the result of sweeping the clauses in order, each assignment visible to the clauses
    after it, until a sweep assigns nothing. Only a clause with at most one literal without a value
    and none true can assign a value or be violated, and a clause's state changes only when one of
    its values is assigned; so only such clauses are visited, at the point the sweeps would reach
    them next (``occurs``, :func:`_occurrences` of ``clauses``, keeps the counts). The other visits
    would do nothing."""
    if occurs_split is None and occurs is None:
        occurs_split = _occurrences_split(clauses)
    known: dict[tuple[str, str], Derivation] = dict(facts)
    problems: list[str] = []
    unknown = list(clause_lens) if clause_lens is not None else [len(cl[2]) for cl in clauses]
    satisfied = [False] * len(clauses)
    occ_pos = occurs_split[0] if occurs_split is not None else None
    occ_neg = occurs_split[1] if occurs_split is not None else None
    occ_pos_get = occ_pos.get if occ_pos is not None else None
    occ_neg_get = occ_neg.get if occ_neg is not None else None
    cand_pending: list[int] = list(unit_init) if unit_init is not None else [j for j, u in enumerate(unknown) if u <= 1]
    cand_append = cand_pending.append
    if occ_pos_get is not None:
        for k, d in known.items():
            if d.value:
                for j in occ_pos_get(k, ()):
                    satisfied[j] = True
                for j in occ_neg_get(k, ()):
                    if not satisfied[j]:
                        u = unknown[j] - 1
                        unknown[j] = u
                        if u <= 1:
                            cand_append(j)
            else:
                for j in occ_neg_get(k, ()):
                    satisfied[j] = True
                for j in occ_pos_get(k, ()):
                    if not satisfied[j]:
                        u = unknown[j] - 1
                        unknown[j] = u
                        if u <= 1:
                            cand_append(j)
    else:
        occurs_get = occurs.get
        for k, d in known.items():
            dv = d.value
            for j, v in occurs_get(k, ()):
                if dv == v:
                    satisfied[j] = True
                else:
                    u = unknown[j] - 1
                    unknown[j] = u
                    if u <= 1:
                        cand_append(j)
    # this sweep's clauses still to visit (a heap of clause indices) and those of the next sweep
    pending = sorted({j for j in cand_pending if not satisfied[j] and unknown[j] <= 1})
    queued = set(pending)
    later: set[int] = set()
    known_get = known.get
    heappop = heapq.heappop
    heappush = heapq.heappush
    while pending:
        while pending:
            j = heappop(pending)
            if satisfied[j]:
                continue
            if packed_lits is not None:
                open_k = None
                open_v = False
                n_open = 0
                for lk, lv in packed_lits[j]:
                    d = known_get(lk)
                    if d is None:
                        n_open += 1
                        open_k = lk
                        open_v = lv
                    elif d.value == lv:
                        satisfied[j] = True
                        break
                else:
                    if n_open == 0:
                        tid, _, lits = clauses[j]
                        premises = (
                            tuple((subj_of[s], p, not v) for s, p, v in lits)
                            if subj_of is not None else tuple((s, p, not v) for s, p, v in lits)
                        )
                        msg = f"{tid} is violated by " + ", ".join(f"{s}:{literal_str((p, v))}" for s, p, v in premises)
                        if msg not in problems:
                            problems.append(msg)
                    elif n_open == 1:
                        satisfied[j] = True
                        tid, status, lits = clauses[j]
                        if len(lits) == 2:
                            s0, p0, v0 = lits[0]
                            s1, p1, v1 = lits[1]
                            if (s0, p0) == open_k and v0 == open_v:
                                ps, pp, pv = s1, p1, not v1
                            else:
                                ps, pp, pv = s0, p0, not v0
                            premises = ((subj_of[ps], pp, pv),) if subj_of is not None else ((ps, pp, pv),)
                            p_st = known[(ps, pp)].status
                            st = status if STATUS_RANK.get(status, -1) <= STATUS_RANK.get(p_st, -1) else p_st
                        else:
                            s, p = open_k
                            raw_premises = tuple((a, b, not w) for a, b, w in lits if (a, b, w) != (s, p, open_v))
                            premises = (
                                tuple((subj_of[a], b, w) for a, b, w in raw_premises)
                                if subj_of is not None else raw_premises
                            )
                            st = status
                            st_r = STATUS_RANK.get(st, -1)
                            for a, b, _ in raw_premises:
                                pst = known[(a, b)].status
                                pr = STATUS_RANK.get(pst, -1)
                                if pr < st_r:
                                    st = pst
                                    st_r = pr
                        known[open_k] = Derivation(open_v, st, tid, premises)
                        if occ_pos_get is not None:
                            sat_list = occ_pos_get(open_k, ()) if open_v else occ_neg_get(open_k, ())
                            dec_list = occ_neg_get(open_k, ()) if open_v else occ_pos_get(open_k, ())
                            for q in sat_list:
                                satisfied[q] = True
                            for q in dec_list:
                                if not satisfied[q]:
                                    u = unknown[q] - 1
                                    unknown[q] = u
                                    if u <= 1:
                                        if q <= j:
                                            later.add(q)
                                        elif q not in queued:
                                            queued.add(q)
                                            heappush(pending, q)
                        else:
                            for q, w in occurs[open_k]:
                                if satisfied[q]:
                                    continue
                                if w == open_v:
                                    satisfied[q] = True
                                    continue
                                u = unknown[q] - 1
                                unknown[q] = u
                                if u <= 1:
                                    if q <= j:
                                        later.add(q)
                                    elif q not in queued:
                                        queued.add(q)
                                        heappush(pending, q)
                continue
            tid, status, lits = clauses[j]
            open_lit = None
            n_open = 0
            for lit in lits:
                d = known_get((lit[0], lit[1]))
                if d is None:
                    n_open += 1
                    open_lit = lit
                elif d.value == lit[2]:
                    satisfied[j] = True
                    break
            else:
                if n_open == 0:
                    premises = (
                        tuple((subj_of[s], p, not v) for s, p, v in lits)
                        if subj_of is not None else tuple((s, p, not v) for s, p, v in lits)
                    )
                    msg = f"{tid} is violated by " + ", ".join(f"{s}:{literal_str((p, v))}" for s, p, v in premises)
                    if msg not in problems:
                        problems.append(msg)
                elif n_open == 1:
                    satisfied[j] = True
                    s, p, v = open_lit
                    raw_premises = tuple((a, b, not w) for a, b, w in lits if (a, b, w) != (s, p, v))
                    premises = (
                        tuple((subj_of[a], b, w) for a, b, w in raw_premises)
                        if subj_of is not None else raw_premises
                    )
                    st = weakest([status] + [known[(a, b)].status for a, b, _ in raw_premises])
                    open_k = (s, p)
                    known[open_k] = Derivation(v, st, tid, premises)
                    if occ_pos_get is not None:
                        sat_list = occ_pos_get(open_k, ()) if v else occ_neg_get(open_k, ())
                        dec_list = occ_neg_get(open_k, ()) if v else occ_pos_get(open_k, ())
                        for q in sat_list:
                            satisfied[q] = True
                        for q in dec_list:
                            if not satisfied[q]:
                                u = unknown[q] - 1
                                unknown[q] = u
                                if u <= 1:
                                    if q <= j:
                                        later.add(q)
                                    elif q not in queued:
                                        queued.add(q)
                                        heappush(pending, q)
                    else:
                        for q, w in occurs[open_k]:
                            if satisfied[q]:
                                continue
                            if w == v:
                                satisfied[q] = True
                                continue
                            u = unknown[q] - 1
                            unknown[q] = u
                            if u <= 1:
                                if q <= j:
                                    later.add(q)
                                elif q not in queued:
                                    queued.add(q)
                                    heappush(pending, q)
        pending = sorted(later)
        queued = set(pending)
        later = set()
    return known, problems


def _conditions_status(c: Content | None, t: Theorem, subjects: Mapping[str | None, str]) -> str | None:
    """The weakest status of the side conditions of ``t`` for the given subjects (role -> subject),
    or None if some condition is not established for its subject (then ``t`` does not apply)."""
    statuses = []
    for role, cid in t.conditions:
        subj = subjects.get(role)
        st = established_conditions(c, subj).get(cid) if (c is not None and subj is not None) else None
        if st is None:
            return None
        statuses.append(st)
    return weakest(statuses)


#: How a side condition passes through a construction, for (condition id, operator id): ``all``
#: (the constructed space has it when every argument has it: a product of nonempty spaces is
#: nonempty) or ``any`` (when some argument has it: a disjoint sum is nonempty if a summand is).
#: ``always`` needs no argument condition: a uniform-height cone contains its apex,
#: including when its base is empty. These registered transfers are Lean instances.
#: Other constructors still record their conditions explicitly.
CONDITION_TRANSFERS: dict[tuple[str, str], str] = {
    (NONEMPTY, "product"): "all", (NONEMPTY, "sum"): "any",
    ("nontrivial", "sum"): "any",
    (NONEMPTY, "attached-lines"): "all",
    (NONEMPTY, "indiscrete-double"): "all",
    (NONEMPTY, "private-extension"): "all",
    (NONEMPTY, "countable-power"): "all",
    (NONEMPTY, "kolmogorov-quotient"): "all",
    (NONEMPTY, "uniform-cone"): "always",
    (NONEMPTY, "thin-level-cone"): "always",
    (NONEMPTY, "thick-level-cone"): "always",
    (NONEMPTY, "wedge"): "always",
    (NONEMPTY, "indiscrete-tail-blowup"): "always",
    (NONEMPTY, "indiscrete-loop-blowup"): "always",
    (NONEMPTY, "cofinite-point"): "always",
    (NONEMPTY, "double-cofinite-point"): "always",
    (NONEMPTY, "asymmetric-suspension"): "always",
    (NONEMPTY, "s3-decorated-suspension"): "always",
    (NONEMPTY, "two-pole-extension"): "always",
    (NONEMPTY, "closed-extension"): "always",
    (NONEMPTY, "open-extension"): "always",
    (NONEMPTY, "one-point-compactification"): "always",
    (NONEMPTY, "private-star"): "always",
    (NONEMPTY, "finite-support-extension"): "always",
    (NONEMPTY, "alexandroff-duplicate"): "all",
    (NONEMPTY, "finite-leaf-extension"): "all",
    (NONEMPTY, "cocountable-extension"): "all",
    (NONEMPTY, "private-cocountable-extension"): "all",
    (NONEMPTY, "bernstein-extension"): "any",
    ("nontrivial", "bernstein-extension"): "any",
    (NONEMPTY, "cofinite-refinement"): "all",
    (NONEMPTY, "finite-blade-fan"): "always",
    (NONEMPTY, "countable-blade-fan"): "always",
    (NONEMPTY, "layered-blade-fan"): "always",
    (NONEMPTY, "cantor-sheet"): "all",
    (NONEMPTY, "layered-cantor-sheet"): "all",
    (NONEMPTY, "square-sheet"): "all",
    (NONEMPTY, "layered-square-sheet"): "all",
    (NONEMPTY, "wedge-of-copies"): "all",
    (NONEMPTY, "amalgam-bouquet"): "always",
    (NONEMPTY, "loose-amalgam-bouquet"): "always",
    (NONEMPTY, "tilted-sheet-bouquet"): "always",
    (NONEMPTY, "sharp-tilted-sheet-bouquet"): "always",
    (NONEMPTY, "norm-shell-bouquet"): "always",
    (NONEMPTY, "complete-norm-shell-bouquet"): "always",
    (NONEMPTY, "split-thin-bridge-bouquet"): "always",
    (NONEMPTY, "split-thin-rim-bouquet"): "always",
    (NONEMPTY, "split-uniform-bridge-bouquet"): "always",
    (NONEMPTY, "split-uniform-rim-bouquet"): "always",
    (NONEMPTY, "arens-bridge-tree"): "always",
    (NONEMPTY, "bare-arens-bridge-tree"): "always",
    (NONEMPTY, "uniform-arens-bridge-tree"): "always",
    (NONEMPTY, "bare-uniform-arens-bridge-tree"): "always",
    ("nontrivial", "arens-bridge-tree"): "always",
    ("nontrivial", "bare-arens-bridge-tree"): "always",
    ("nontrivial", "uniform-arens-bridge-tree"): "always",
    ("nontrivial", "bare-uniform-arens-bridge-tree"): "always",
}

_CONDITION_TRANSFERS_BY_OP: dict[str, tuple[tuple[str, str], ...]] = {}
for (_ct_cid, _ct_op), _ct_rule in CONDITION_TRANSFERS.items():
    _CONDITION_TRANSFERS_BY_OP.setdefault(_ct_op, []).append((_ct_cid, _ct_rule))  # type: ignore[arg-type]
_CONDITION_TRANSFERS_BY_OP = {k: tuple(v) for k, v in _CONDITION_TRANSFERS_BY_OP.items()}


#: The suffix :func:`evaluate` gives a repeated argument of a node (``x#2``).
_COPY_SUFFIX_RE = re.compile(r"#\d+$")


def established_conditions(c: Content, subject: str, _stack: tuple[str, ...] = (),
                           _memo: dict | None = None) -> dict[str, str]:
    """The side conditions established for a subject, each with its status: a space's recorded
    conditions (``conditions``), and for a space built by an operator, or a witness expression
    (``product(a, b)``, as :func:`expr_str` writes it), those that :data:`CONDITION_TRANSFERS`
    derives from its arguments' (recursively). A derived condition's status is the weakest of the
    statuses it is derived from (for ``any``, the best such argument's); a recorded condition is
    kept unless a derived one has a better status. Unknown subjects have none."""
    if "#" in subject:
        subject = _COPY_SUFFIX_RE.sub("", subject)
    if _memo is not None and not _stack:
        hit = _memo.get(subject)
        if hit is not None:
            return hit[0] if isinstance(hit, tuple) else hit
    sp = c.spaces.get(subject)
    if sp is not None:
        out = {cid: sc.status for cid, sc in sp.conditions.items() if sc.status in STATUS_RANK}
        if sp.family is not None:
            for cid, fv in inherited_conditions(c, subject).items():
                if fv.status in STATUS_RANK and (cid not in out or STATUS_RANK[fv.status] > STATUS_RANK[out[cid]]):
                    out[cid] = fv.status
        op, args = sp.operator, sp.args
    else:
        try:
            e = parse_expr(subject)
        except (ValueError, IndexError):
            return {}
        if isinstance(e, str):
            return {}
        out = {}
        op, args = e[0], [expr_str(a) for a in e[1]]
    if op is None or not args or subject in _stack:
        if _memo is not None and not _stack and subject not in _memo:
            _memo[subject] = out
        return out
    transfers = _CONDITION_TRANSFERS_BY_OP.get(op)
    if not transfers:
        if _memo is not None and not _stack and subject not in _memo:
            _memo[subject] = out
        return out
    next_stack = (*_stack, subject)
    if _memo is None:
        arg_conds = [established_conditions(c, a, next_stack) for a in args]
    else:  # (:func:`_combine`'s, which has asked about most arguments before)
        arg_conds = [
            (hit[0] if isinstance(hit, tuple) else hit)
            if (hit := _memo.get(a)) is not None
            else established_conditions(c, a, next_stack, _memo)
            for a in args
        ]
    ranks = STATUS_RANK
    for cid, rule in transfers:
        if rule == "always":
            derived = "lean"
        elif rule == "all":
            sts = [ac.get(cid) for ac in arg_conds]
            if not all(x is not None for x in sts):
                continue
            derived = weakest(sts)  # type: ignore[arg-type]
        elif rule == "any":
            sts = [x for ac in arg_conds if (x := ac.get(cid)) is not None]
            if not sts:
                continue
            derived = max(sts, key=ranks.__getitem__)
        else:
            continue
        if cid not in out or ranks[derived] > ranks[out[cid]]:
            out[cid] = derived
    if _memo is not None and not _stack and subject not in _memo:
        _memo[subject] = out
    return out


def _implication_ground(theorems: Iterable[Theorem], subject: str, c: Content | None = None) -> list[GroundClause]:
    out = []
    established: dict[str, str] | None = None  # the subject's conditions, computed when first needed
    for t in theorems:
        # as _conditions_status(c, t, {None: subject}), with the subject's conditions computed once
        statuses = []
        for role, cid in t.conditions:
            if role is not None or c is None:
                break
            if established is None:
                established = established_conditions(c, subject)
            st = established.get(cid)
            if st is None:
                break
            statuses.append(st)
        else:
            # weakest([t.status, "lean"]) is t.status (a valid status; weakest raises otherwise)
            status = (t.status if not statuses and t.status in STATUS_RANK
                      else weakest([t.status, weakest(statuses)]))
            out.append((t.id, status, tuple([(subject, p, v) for p, v in t.implication_clause()])))
    return out


def _transfer_ground(theorems: Iterable[Theorem], result: str, args: Sequence[str],
                     c: Content | None = None) -> list[GroundClause]:
    out = []
    roles = {"result": result, **{f"arg{i}": a for i, a in enumerate(args, start=1)}}
    established: dict[str, dict[str, str]] = {}  # each subject's conditions, computed once

    def conditions_status(t: Theorem) -> str | None:
        """:func:`_conditions_status` of ``t`` for ``roles``."""
        statuses = []
        for role, cid in t.conditions:
            subj = roles.get(role)
            if c is None or subj is None:
                return None
            if subj not in established:
                established[subj] = established_conditions(c, subj)
            st = established[subj].get(cid)
            if st is None:
                return None
            statuses.append(st)
        return weakest(statuses)

    for t in theorems:
        cs = conditions_status(t)
        for cl in t.clauses:
            if not t.clause_conditions(cl):
                status = t.status  # this clause holds with no side condition (``forward_lean``)
            elif cs is None:
                continue
            else:
                status = weakest([t.status, cs])
            lits = []
            for role, p, v in cl:
                if role == "result":
                    lits.append((result, p, v))
                else:
                    k = int(role[3:]) - 1
                    if k >= len(args):
                        break
                    lits.append((args[k], p, v))
            else:
                out.append((t.id, status, tuple(lits)))
    return out


def _asserted_facts(sp: Space, axioms: Iterable[str] = (), c: Content | None = None) -> dict[tuple[str, str], Derivation]:
    """The space's asserted values; an independent value counts under ``axioms`` (a set of axiom
    literals closed under the axiom implications) when one of its cases assumes only literals among
    them, with that case's value and status. A member of a family also has the values it takes from
    its family (:func:`inherited_values`), asserted like its own."""
    allowed = set(axioms) if axioms else None
    out: dict[tuple[str, str], Derivation] = {}
    sid = sp.id
    ranks = STATUS_RANK
    Deriv = Derivation
    if c is not None and sp.family is not None:
        for p, fv in inherited_values(c, sid).items():
            if fv.status in ranks:
                out[(sid, p)] = Deriv(fv.value, fv.status, family=fv.key)
    for p, v in sp.values.items():
        rv = v.value
        if rv == "true":
            if v.status in ranks:
                out[(sid, p)] = Deriv(True, v.status, recorded=True)
        elif rv == "false":
            if v.status in ranks:
                out[(sid, p)] = Deriv(False, v.status, recorded=True)
        elif allowed and rv == "independent":
            for cs in v.cases:
                if cs.axioms and cs.status in ranks and allowed.issuperset(cs.axioms):
                    out[(sid, p)] = Deriv(cs.value, cs.status, recorded=True, case=cs.axioms)
                    break
    return out


_ROLE_GROUND_KEYS = {"_r": ("_imp_ground_r", "_imp_clause_r"), "_a0": ("_imp_ground_a0", "_imp_clause_a0"), "_a1": ("_imp_ground_a1", "_imp_clause_a1")}


def _implication_ground_with_est(theorems: Iterable[Theorem], subject: str,
                                 established: Mapping[str, str] | None) -> list[GroundClause]:
    out = []
    append = out.append
    ranks = STATUS_RANK
    est_get = None if established is None else established.get
    rkeys = _ROLE_GROUND_KEYS.get(subject)
    for t in theorems:
        conds = t.conditions
        if not conds:
            if rkeys is not None:
                gk, ck = rkeys
                td = t.__dict__
                g = td.get(gk)
                if g is None:
                    st = t.status
                    status = st if st in ranks else weakest([st, weakest([])])
                    lits = td.get(ck)
                    if lits is None:
                        lits = td[ck] = tuple((subject, p, v) for p, v in t.implication_clause())
                    g = td[gk] = (t.id, status, lits)
                append(g)
                continue
            st = t.status
            status = st if st in ranks else weakest([st, weakest([])])
        else:
            if est_get is None:
                continue
            statuses = []
            for role, cid in conds:
                if role is not None:
                    break
                st = est_get(cid)
                if st is None:
                    break
                statuses.append(st)
            else:
                status = (t.status if not statuses and t.status in ranks
                          else weakest([t.status, weakest(statuses)]))
            if len(statuses) != len(conds):
                continue
        if rkeys is not None:
            ck = rkeys[1]
            td = t.__dict__
            lits = td.get(ck)
            if lits is None:
                lits = td[ck] = tuple((subject, p, v) for p, v in t.implication_clause())
        else:
            lits = tuple((subject, p, v) for p, v in t.implication_clause())
        append((t.id, status, lits))
    return out


def _transfer_ground_with_est(theorems: Iterable[Theorem], result: str, args: Sequence[str],
                              est_by_role: Mapping[str, Mapping[str, str]]) -> list[GroundClause]:
    out = []
    roles = {"result": result, **{f"arg{i}": a for i, a in enumerate(args, start=1)}}

    def conditions_status(t: Theorem) -> str | None:
        statuses = []
        for role, cid in t.conditions:
            subj = roles.get(role)
            if subj is None:
                return None
            est = est_by_role.get(subj)
            if est is None:
                return None
            st = est.get(cid)
            if st is None:
                return None
            statuses.append(st)
        return weakest(statuses)

    for t in theorems:
        cs = conditions_status(t)
        for cl in t.clauses:
            if not t.clause_conditions(cl):
                status = t.status
            elif cs is None:
                continue
            else:
                status = weakest([t.status, cs])
            lits = []
            for role, p, v in cl:
                if role == "result":
                    lits.append((result, p, v))
                else:
                    k = int(role[3:]) - 1
                    if k >= len(args):
                        break
                    lits.append((args[k], p, v))
            else:
                out.append((t.id, status, tuple(lits)))
    return out


def _row_memo(c: Content) -> dict:
    """What :func:`_combine` remembers of the content for as long as its rows are kept (it is
    emptied with them, ``RowCache.clear``): the closure of each set of axioms and the side
    conditions established for each subject, which every row of a subject or built from it asks."""
    rows = c._rows
    try:
        return rows.memo
    except AttributeError:
        try:
            rows.memo = memo = {}
        except AttributeError:  # (rows kept in a plain dict)
            return {}
        return memo


def _established(c: Content, subject: str, memo: dict) -> tuple[dict[str, str], tuple]:
    """:func:`established_conditions` of ``subject`` (not to be changed), and its items sorted."""
    hit = memo.get(subject)
    if not isinstance(hit, tuple):  # (:func:`established_conditions` keeps the bare dict there)
        est = established_conditions(c, subject, _memo=memo) if hit is None else hit
        hit = memo[subject] = (est, tuple(sorted(est.items())))
    return hit


def _combine(subject: str, own: Mapping, args: Sequence[Row], operator: str | None, c: Content,
             axioms: Iterable[str], induced: bool = True, defer: bool = False,
             _zfc_prefact: dict | None = None) -> Row:
    """The row of ``subject`` from its own facts and the rows of its arguments. With ``defer``,
    where the row is the kernel's to derive from its facts and the kernel's rows of its
    arguments, what it is derived from instead (a tuple, for :func:`_derive_deferred`)."""
    memo = _row_memo(c)
    if axioms:
        given = axioms if type(axioms) is tuple else tuple(axioms)
        axioms = memo.get(("axioms", given))
        if axioms is None:
            axioms = memo["axioms", given] = tuple(sorted(axiom_closure(c, given)))
    else:
        axioms = ()
    if c._char_by_space is None:
        cbs: dict[str, list[str]] = {}
        for t in c.theorems.values():
            if t.kind == "characterisation":
                for sid in t.spaces:
                    cbs.setdefault(sid, []).append(t.id)
        c._char_by_space = {sid: tuple(tids) for sid, tids in cbs.items()}
    excluded = c._char_by_space.get(subject, ()) if induced else ()
    if not args:
        est_r, est_r_key = _established(c, subject, memo)
        arg_roles_t: tuple[str, ...] = ()
        est_args_key: tuple = ()
        if NATIVE_PROPAGATION:
            groundings = c._combine_cache.get("groundings")
            if groundings is None:
                groundings = c._combine_cache["groundings"] = {}
            kind = (len(c.theorems), len(c.properties), operator, (), induced)
            entry = groundings.get(kind)
            if entry is None:
                if len(groundings) >= _GROUNDINGS_KEPT:
                    del groundings[next(iter(groundings))]
                table, prop_index = _theory_table(c, induced)
                roles = ("_r",)
                role_index = {"_r": 0}
                grounding = table.ground(operator, [], 1, induced)
                entry = (grounding, roles, role_index, prop_index, table, {})
                groundings[kind] = entry
            grounding, roles, role_index, prop_index, table, presents = entry
            present_key = (axioms, est_r_key, (), excluded)
            present = presents.get(present_key)
            if present is None:
                established = [{cid: STATUS_RANK[st] for cid, st in est_r.items()}]
                present = presents[present_key] = table.present(grounding, list(axioms), established,
                                                                _COPY_SUFFIX_RE.sub("", subject))
            if defer and LAZY_ROWS and ROW_FACTS:
                if _zfc_prefact is not None:
                    pf_key = (subject, id(prop_index))
                    pf = _zfc_prefact.get(pf_key)
                    if pf is None:
                        facts = {("_r" if s == subject else s, p): d for (s, p), d in own.items()} if own else {}
                        pf = _zfc_prefact[pf_key] = _fact_lists(facts, role_index, prop_index)
                    lists, derivations = pf
                else:
                    facts = {("_r" if s == subject else s, p): d for (s, p), d in own.items()} if own else {}
                    lists, derivations = _fact_lists(facts, role_index, prop_index)
                return (subject, grounding, [subject], [], present, lists, prop_index, table, derivations)
            facts = {("_r" if s == subject else s, p): d for (s, p), d in own.items()} if own else {}
            return _combine_native(subject, facts, {"_r": subject}, grounding, roles, role_index, prop_index, present,
                                   arg_rows=None, table=table)
        role_of = {subject: "_r"}
        subj_of = {"_r": subject}
        arg_roles: list[str] = []
        facts = {("_r" if s == subject else s, p): d for (s, p), d in own.items()} if own else {}
        est_by_role = {"_r": est_r}
        cache_key = (
            len(c.theorems), len(c.properties), axioms, operator, (),
            est_r_key, (), induced, excluded,
        )
    else:
        role_of = {subject: "_r"}
        subj_of = {"_r": subject}
        arg_roles = []
        for i, a in enumerate(args):
            asubj = a.subject
            tag = role_of.get(asubj)
            if tag is None:
                tag = f"_a{i}"
                role_of[asubj] = tag
                subj_of[tag] = asubj
            arg_roles.append(tag)
        arg_roles_t = tuple(arg_roles)
        rows_apart = NATIVE_PROPAGATION and "_r" not in arg_roles_t
        if own:
            facts = {(role_of.get(s, s), p): d for (s, p), d in own.items()}
        else:
            facts = {}
        if not rows_apart:
            for a, tag in zip(args, arg_roles):
                for p, d in a.derivations.items():
                    facts.setdefault((tag, p), d)
        if operator is not None:
            est_by_role: dict[str, dict[str, str]] = {}
            est_keys: dict[str, tuple] = {}
            for a, tag in zip(args, arg_roles):
                if tag not in est_by_role:
                    est_by_role[tag], est_keys[tag] = _established(c, a.subject, memo)
            est_args_key = tuple([est_keys[tag] for tag in arg_roles])
            hit_r = memo.get(subject)
            if hit_r is not None:
                est_r, est_r_key = hit_r
            elif subject in c.spaces or "#" in subject:
                est_r, est_r_key = _established(c, subject, memo)
            else:
                transfers = _CONDITION_TRANSFERS_BY_OP.get(operator)
                if not transfers:
                    est_r, est_r_key = {}, ()
                    memo[subject] = (est_r, est_r_key)
                else:
                    arg_conds = [est_by_role[tag] for tag in arg_roles]
                    ranks = STATUS_RANK
                    est_r = {}
                    for cid, rule in transfers:
                        if rule == "always":
                            derived = "lean"
                        elif rule == "all":
                            sts = [ac.get(cid) for ac in arg_conds]
                            if not all(x is not None for x in sts):
                                continue
                            derived = weakest(sts)  # type: ignore[arg-type]
                        elif rule == "any":
                            sts = [x for ac in arg_conds if (x := ac.get(cid)) is not None]
                            if not sts:
                                continue
                            derived = max(sts, key=ranks.__getitem__)
                        else:
                            continue
                        if cid not in est_r or ranks[derived] > ranks[est_r[cid]]:
                            est_r[cid] = derived
                    est_r_key = tuple(sorted(est_r.items())) if est_r else ()
                    memo[subject] = (est_r, est_r_key)
            est_by_role["_r"] = est_r
        else:
            est_r, est_r_key = _established(c, subject, memo)
            est_by_role = {"_r": est_r}
            est_args_key = ()
        if NATIVE_PROPAGATION:
            groundings = c._combine_cache.get("groundings")
            if groundings is None:
                groundings = c._combine_cache["groundings"] = {}
            kind = (len(c.theorems), len(c.properties), operator, arg_roles_t, induced)
            entry = groundings.get(kind)
            if entry is None:
                if len(groundings) >= _GROUNDINGS_KEPT:
                    del groundings[next(iter(groundings))]
                table, prop_index = _theory_table(c, induced)
                roles = ("_r", *dict.fromkeys(r for r in arg_roles if r != "_r"))
                role_index = {r: i for i, r in enumerate(roles)}
                grounding = table.ground(operator, [role_index[r] for r in arg_roles], len(roles), induced)
                entry = (grounding, roles, role_index, prop_index, table, {})
                groundings[kind] = entry
            grounding, roles, role_index, prop_index, table, presents = entry
            present_key = (axioms, est_r_key, est_args_key, excluded)
            present = presents.get(present_key)
            if present is None:
                established = [
                    None if (est := est_by_role.get(r)) is None else {cid: STATUS_RANK[st] for cid, st in est.items()}
                    for r in roles
                ]
                present = presents[present_key] = table.present(grounding, list(axioms), established,
                                                                _COPY_SUFFIX_RE.sub("", subject))
            arg_rows = None
            if rows_apart:
                seen_tags: dict[str, tuple[int, Any]] = {}
                all_native = True
                for a, tag in zip(args, arg_roles):
                    if tag not in seen_tags:
                        native = a.__dict__.get("_native")
                        if native is not None and native[3] is table:
                            seen_tags[tag] = (role_index[tag], native[1])
                        else:
                            all_native = False
                            seen_tags[tag] = (role_index[tag], a.derivations)
                arg_rows = list(seen_tags.values())
                if defer and LAZY_ROWS and all_native:
                    if not own:
                        return (subject, grounding, [subj_of[r] for r in roles], arg_rows, present, None, prop_index,
                                table, {})
                    if ROW_FACTS:
                        if _zfc_prefact is not None:
                            pf_key = (subject, id(prop_index))
                            pf = _zfc_prefact.get(pf_key)
                            if pf is None:
                                pf = _zfc_prefact[pf_key] = _fact_lists(facts, role_index, prop_index)
                            lists, derivations = pf
                        else:
                            lists, derivations = _fact_lists(facts, role_index, prop_index)
                        return (subject, grounding, [subj_of[r] for r in roles], arg_rows, present, lists, prop_index,
                                table, derivations)
            return _combine_native(subject, facts, subj_of, grounding, roles, role_index, prop_index, present,
                                   arg_rows=arg_rows, table=table)
        cache_key = (
            len(c.theorems), len(c.properties), axioms, operator, arg_roles_t,
            est_r_key, est_args_key, induced, excluded,
        )
    cache_key += ("python",)
    entry = c._combine_cache.get(cache_key)
    if entry is None:
        entry = c._combine_cache[cache_key] = _python_clause_set(
            c, axioms, operator, arg_roles, induced, subject, est_r, est_by_role)
    clauses, occ_bundle, clause_lens, packed_lits, phase_blocked, secondary, deferred, position = entry
    int_struct = occ_bundle[3]
    derived_order, target_val, problems = _unit_propagate_int(
        facts, clauses, int_struct, clause_lens=clause_lens, subj_of=subj_of, unit_init=occ_bundle[2],
    )
    best = _preferred_derivations_int(
        facts, clauses, derived_order, target_val, int_struct,
        clause_lens=clause_lens, phase_blocked=phase_blocked,
        subj_of=subj_of, unit_init=occ_bundle[2],
    )
    row = Row(subject)
    row_derivs = row.derivations
    for (s, p), d in facts.items():
        if s == "_r":
            row_derivs[p] = d
    id_to_key = int_struct[1]
    for ki, open_v, st, j in derived_order:
        s, p = id_to_key[ki]
        if s == "_r":
            d = best.get(ki)
            if d is None:
                tid, _, lits = clauses[j]
                if subj_of is not None:
                    premises = tuple((subj_of[a], b, not w) for a, b, w in lits if (a, b, w) != (s, p, open_v))
                else:
                    premises = tuple((a, b, not w) for a, b, w in lits if (a, b, w) != (s, p, open_v))
                d = Derivation(open_v, st, tid, premises)
            row_derivs[p] = d
    row.contradictions = problems
    return row


def _unit_propagate_int(
    facts: Mapping[tuple[str, str], Derivation],
    clauses: Sequence[GroundClause],
    int_struct: tuple,
    *,
    clause_lens: Sequence[int],
    subj_of: Mapping[str, str] | None,
    unit_init: Sequence[int],
) -> tuple[list[tuple[int, bool, str, int]], list[int], list[str]]:
    """Integer-indexed counterpart of :func:`_unit_propagate` for :func:`_combine`."""
    (
        key_to_id, id_to_key, int_lits, _is_sec_i, _pos_i, cl_rank, _cl_def, _cl_tid,
        occ_pos_nd, occ_neg_nd, occ_pos_df, occ_neg_df,
        blk_pref_len, _blk_def, blk_tails,
        blk_pos_nd, blk_neg_nd, blk_pos_df, blk_neg_df,
        tail_pos_nd, tail_neg_nd, tail_pos_df, tail_neg_df,
    ) = int_struct
    n_keys = len(id_to_key)
    known_val = [-1] * n_keys
    known_rank = [-2] * n_keys
    known_st: list[str] = [""] * n_keys
    rank_get = STATUS_RANK.get
    n_clauses = len(clauses)
    unknown = list(clause_lens)
    satisfied = [False] * n_clauses
    blk_unk = list(blk_pref_len)
    blk_sat = [False] * len(blk_pref_len)
    cand_pending: list[int] = list(unit_init)
    cand_append = cand_pending.append
    k2i_get = key_to_id.get
    no_clause = _NO_CLAUSE
    has_deferred = any(_cl_def)

    def _assign_init(
        ki: int,
        dv: bool,
        satisfied=satisfied,
        unknown=unknown,
        blk_sat=blk_sat,
        blk_unk=blk_unk,
        clause_lens=clause_lens,
        known_val=known_val,
        occ_pos_nd=occ_pos_nd,
        occ_neg_nd=occ_neg_nd,
        occ_pos_df=occ_pos_df,
        occ_neg_df=occ_neg_df,
        blk_pos_nd=blk_pos_nd,
        blk_neg_nd=blk_neg_nd,
        blk_pos_df=blk_pos_df,
        blk_neg_df=blk_neg_df,
        tail_pos_nd=tail_pos_nd,
        tail_neg_nd=tail_neg_nd,
        tail_pos_df=tail_pos_df,
        tail_neg_df=tail_neg_df,
        blk_tails=blk_tails,
        cand_append=cand_append,
        no_clause=no_clause,
        has_deferred=has_deferred,
    ) -> None:
        if dv:
            for j in occ_pos_nd[ki]:
                satisfied[j] = True
            for j in occ_neg_nd[ki]:
                if not satisfied[j]:
                    u = unknown[j] - 1
                    unknown[j] = u
                    if u <= 1:
                        cand_append(j)
            for b in blk_pos_nd[ki]:
                blk_sat[b] = True
            for b in blk_neg_nd[ki]:
                if not blk_sat[b]:
                    u = blk_unk[b] - 1
                    blk_unk[b] = u
                    if u == 1:
                        for j, tk, tv in blk_tails[b]:
                            if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] == (0 if tv else 1):
                                cand_append(j)
                    elif u == 0:
                        for j, tk, tv in blk_tails[b]:
                            if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] != (1 if tv else 0):
                                cand_append(j)
            for b, j in tail_neg_nd[ki]:
                if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[j] != no_clause and not satisfied[j]:
                    cand_append(j)
            if has_deferred:
                for j in occ_pos_df[ki]:
                    satisfied[j] = True
                for j in occ_neg_df[ki]:
                    if not satisfied[j]:
                        u = unknown[j] - 1
                        unknown[j] = u
                        if u <= 1:
                            cand_append(j)
                for b in blk_pos_df[ki]:
                    blk_sat[b] = True
                for b in blk_neg_df[ki]:
                    if not blk_sat[b]:
                        u = blk_unk[b] - 1
                        blk_unk[b] = u
                        if u == 1:
                            for j, tk, tv in blk_tails[b]:
                                if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] == (0 if tv else 1):
                                    cand_append(j)
                        elif u == 0:
                            for j, tk, tv in blk_tails[b]:
                                if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] != (1 if tv else 0):
                                    cand_append(j)
                for b, j in tail_neg_df[ki]:
                    if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[j] != no_clause and not satisfied[j]:
                        cand_append(j)
        else:
            for j in occ_neg_nd[ki]:
                satisfied[j] = True
            for j in occ_pos_nd[ki]:
                if not satisfied[j]:
                    u = unknown[j] - 1
                    unknown[j] = u
                    if u <= 1:
                        cand_append(j)
            for b in blk_neg_nd[ki]:
                blk_sat[b] = True
            for b in blk_pos_nd[ki]:
                if not blk_sat[b]:
                    u = blk_unk[b] - 1
                    blk_unk[b] = u
                    if u == 1:
                        for j, tk, tv in blk_tails[b]:
                            if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] == (0 if tv else 1):
                                cand_append(j)
                    elif u == 0:
                        for j, tk, tv in blk_tails[b]:
                            if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] != (1 if tv else 0):
                                cand_append(j)
            for b, j in tail_pos_nd[ki]:
                if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[j] != no_clause and not satisfied[j]:
                    cand_append(j)
            if has_deferred:
                for j in occ_neg_df[ki]:
                    satisfied[j] = True
                for j in occ_pos_df[ki]:
                    if not satisfied[j]:
                        u = unknown[j] - 1
                        unknown[j] = u
                        if u <= 1:
                            cand_append(j)
                for b in blk_neg_df[ki]:
                    blk_sat[b] = True
                for b in blk_pos_df[ki]:
                    if not blk_sat[b]:
                        u = blk_unk[b] - 1
                        blk_unk[b] = u
                        if u == 1:
                            for j, tk, tv in blk_tails[b]:
                                if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] == (0 if tv else 1):
                                    cand_append(j)
                        elif u == 0:
                            for j, tk, tv in blk_tails[b]:
                                if clause_lens[j] != no_clause and not satisfied[j] and known_val[tk] != (1 if tv else 0):
                                    cand_append(j)
                for b, j in tail_pos_df[ki]:
                    if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[j] != no_clause and not satisfied[j]:
                        cand_append(j)

    init_keys: list[tuple[int, bool]] = []
    init_append = init_keys.append
    for k, d in facts.items():
        ki = k2i_get(k)
        if ki is None:
            continue
        dv = d.value
        known_val[ki] = 1 if dv else 0
        known_rank[ki] = rank_get(d.status, -1)
        known_st[ki] = d.status
        init_append((ki, dv))
    for ki, dv in init_keys:
        _assign_init(ki, dv)
    pending = sorted({j for j in cand_pending if not satisfied[j] and clause_lens[j] != no_clause})
    queued = set(pending)
    queued_add = queued.add
    later: set[int] = set()
    later_add = later.add
    problems: list[str] = []
    derived_order: list[tuple[int, bool, str, int]] = []
    derived_append = derived_order.append
    heappop = heapq.heappop
    heappush = heapq.heappush
    while pending:
        while pending:
            j = heappop(pending)
            if satisfied[j]:
                continue
            il = int_lits[j]
            if len(il) == 2:
                k0, v0 = il[0]
                k1, v1 = il[1]
                kv0 = known_val[k0]
                kv1 = known_val[k1]
                if kv0 == v0 or kv1 == v1:
                    satisfied[j] = True
                    continue
                if kv0 < 0:
                    if kv1 < 0:
                        continue
                    open_ki = k0
                    open_v = v0
                    n_open = 1
                    pk = k1
                elif kv1 < 0:
                    open_ki = k1
                    open_v = v1
                    n_open = 1
                    pk = k0
                else:
                    n_open = 0
                    pk = -1
            else:
                open_ki = -1
                open_v = False
                n_open = 0
                pk = -1
                for ki, lv in il:
                    kv = known_val[ki]
                    if kv < 0:
                        n_open += 1
                        open_ki = ki
                        open_v = lv
                    elif kv == lv:
                        satisfied[j] = True
                        break
                else:
                    pass
                if satisfied[j]:
                    continue
            if n_open == 0:
                tid, _, lits = clauses[j]
                premises = (
                    tuple((subj_of[s], p, not v) for s, p, v in lits)
                    if subj_of is not None else tuple((s, p, not v) for s, p, v in lits)
                )
                msg = f"{tid} is violated by " + ", ".join(f"{s}:{literal_str((p, v))}" for s, p, v in premises)
                if msg not in problems:
                    problems.append(msg)
            elif n_open == 1:
                satisfied[j] = True
                st = clauses[j][1]
                st_r = cl_rank[j]
                if pk >= 0:
                    pr = known_rank[pk]
                    if pr < st_r:
                        st = known_st[pk]
                        st_r = pr
                else:
                    for ki, lv in il:
                        if ki == open_ki and lv == open_v:
                            continue
                        pr = known_rank[ki]
                        if pr < st_r:
                            st = known_st[ki]
                            st_r = pr
                known_val[open_ki] = 1 if open_v else 0
                known_rank[open_ki] = st_r
                known_st[open_ki] = st
                derived_append((open_ki, open_v, st, j))
                if open_v:
                    for q in occ_pos_nd[open_ki]:
                        satisfied[q] = True
                    for q in occ_neg_nd[open_ki]:
                        if not satisfied[q]:
                            u = unknown[q] - 1
                            unknown[q] = u
                            if u <= 1:
                                if q <= j:
                                    later_add(q)
                                elif q not in queued:
                                    queued_add(q)
                                    heappush(pending, q)
                    for b in blk_pos_nd[open_ki]:
                        blk_sat[b] = True
                    for b in blk_neg_nd[open_ki]:
                        if not blk_sat[b]:
                            u = blk_unk[b] - 1
                            blk_unk[b] = u
                            if u == 1:
                                for q, tk, tv in blk_tails[b]:
                                    if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] == (0 if tv else 1):
                                        if q <= j:
                                            later_add(q)
                                        elif q not in queued:
                                            queued_add(q)
                                            heappush(pending, q)
                            elif u == 0:
                                for q, tk, tv in blk_tails[b]:
                                    if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] != (1 if tv else 0):
                                        if q <= j:
                                            later_add(q)
                                        elif q not in queued:
                                            queued_add(q)
                                            heappush(pending, q)
                    for b, q in tail_neg_nd[open_ki]:
                        if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[q] != no_clause and not satisfied[q]:
                            if q <= j:
                                later_add(q)
                            elif q not in queued:
                                queued_add(q)
                                heappush(pending, q)
                    if has_deferred:
                        for q in occ_pos_df[open_ki]:
                            satisfied[q] = True
                        for q in occ_neg_df[open_ki]:
                            if not satisfied[q]:
                                u = unknown[q] - 1
                                unknown[q] = u
                                if u <= 1:
                                    if q <= j:
                                        later_add(q)
                                    elif q not in queued:
                                        queued_add(q)
                                        heappush(pending, q)
                        for b in blk_pos_df[open_ki]:
                            blk_sat[b] = True
                        for b in blk_neg_df[open_ki]:
                            if not blk_sat[b]:
                                u = blk_unk[b] - 1
                                blk_unk[b] = u
                                if u == 1:
                                    for q, tk, tv in blk_tails[b]:
                                        if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] == (0 if tv else 1):
                                            if q <= j:
                                                later_add(q)
                                            elif q not in queued:
                                                queued_add(q)
                                                heappush(pending, q)
                                elif u == 0:
                                    for q, tk, tv in blk_tails[b]:
                                        if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] != (1 if tv else 0):
                                            if q <= j:
                                                later_add(q)
                                            elif q not in queued:
                                                queued_add(q)
                                                heappush(pending, q)
                        for b, q in tail_neg_df[open_ki]:
                            if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[q] != no_clause and not satisfied[q]:
                                if q <= j:
                                    later_add(q)
                                elif q not in queued:
                                    queued_add(q)
                                    heappush(pending, q)
                else:
                    for q in occ_neg_nd[open_ki]:
                        satisfied[q] = True
                    for q in occ_pos_nd[open_ki]:
                        if not satisfied[q]:
                            u = unknown[q] - 1
                            unknown[q] = u
                            if u <= 1:
                                if q <= j:
                                    later_add(q)
                                elif q not in queued:
                                    queued_add(q)
                                    heappush(pending, q)
                    for b in blk_neg_nd[open_ki]:
                        blk_sat[b] = True
                    for b in blk_pos_nd[open_ki]:
                        if not blk_sat[b]:
                            u = blk_unk[b] - 1
                            blk_unk[b] = u
                            if u == 1:
                                for q, tk, tv in blk_tails[b]:
                                    if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] == (0 if tv else 1):
                                        if q <= j:
                                            later_add(q)
                                        elif q not in queued:
                                            queued_add(q)
                                            heappush(pending, q)
                            elif u == 0:
                                for q, tk, tv in blk_tails[b]:
                                    if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] != (1 if tv else 0):
                                        if q <= j:
                                            later_add(q)
                                        elif q not in queued:
                                            queued_add(q)
                                            heappush(pending, q)
                    for b, q in tail_pos_nd[open_ki]:
                        if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[q] != no_clause and not satisfied[q]:
                            if q <= j:
                                later_add(q)
                            elif q not in queued:
                                queued_add(q)
                                heappush(pending, q)
                    if has_deferred:
                        for q in occ_neg_df[open_ki]:
                            satisfied[q] = True
                        for q in occ_pos_df[open_ki]:
                            if not satisfied[q]:
                                u = unknown[q] - 1
                                unknown[q] = u
                                if u <= 1:
                                    if q <= j:
                                        later_add(q)
                                    elif q not in queued:
                                        queued_add(q)
                                        heappush(pending, q)
                        for b in blk_neg_df[open_ki]:
                            blk_sat[b] = True
                        for b in blk_pos_df[open_ki]:
                            if not blk_sat[b]:
                                u = blk_unk[b] - 1
                                blk_unk[b] = u
                                if u == 1:
                                    for q, tk, tv in blk_tails[b]:
                                        if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] == (0 if tv else 1):
                                            if q <= j:
                                                later_add(q)
                                            elif q not in queued:
                                                queued_add(q)
                                                heappush(pending, q)
                                elif u == 0:
                                    for q, tk, tv in blk_tails[b]:
                                        if clause_lens[q] != no_clause and not satisfied[q] and known_val[tk] != (1 if tv else 0):
                                            if q <= j:
                                                later_add(q)
                                            elif q not in queued:
                                                queued_add(q)
                                                heappush(pending, q)
                        for b, q in tail_pos_df[open_ki]:
                            if not blk_sat[b] and blk_unk[b] <= 1 and clause_lens[q] != no_clause and not satisfied[q]:
                                if q <= j:
                                    later_add(q)
                                elif q not in queued:
                                    queued_add(q)
                                    heappush(pending, q)
        if not later:
            break
        pending = sorted(q for q in later if not satisfied[q] and clause_lens[q] != no_clause)
        queued = set(pending)
        queued_add = queued.add
        later.clear()
    return derived_order, known_val, problems


def _preferred_derivations_int(
    facts: Mapping[tuple[str, str], Derivation],
    clauses: Sequence[GroundClause],
    derived_order: Sequence[tuple[int, bool, str, int]],
    target_val: Sequence[int],
    int_struct: tuple,
    *,
    clause_lens: Sequence[int],
    phase_blocked: Mapping[tuple[str, int], list[bool]],
    subj_of: Mapping[str, str] | None,
    unit_init: Sequence[int],
) -> dict[int, Derivation]:
    """Integer-indexed counterpart of :func:`_preferred_derivations` for :func:`_combine`."""
    (
        key_to_id, id_to_key, int_lits, is_sec_i, pos_i, cl_rank, cl_def, cl_tid,
        occ_pos_nd, occ_neg_nd, occ_pos_df, occ_neg_df,
        blk_pref_len, blk_def, blk_tails,
        blk_pos_nd, blk_neg_nd, blk_pos_df, blk_neg_df,
        tail_pos_nd, tail_neg_nd, tail_pos_df, tail_neg_df,
    ) = int_struct
    n_keys = len(id_to_key)
    known_val = [-1] * n_keys
    known_rank = [-2] * n_keys
    known_st: list[str] = [""] * n_keys
    depth = [0] * n_keys
    rank_get = STATUS_RANK.get
    k2i_get = key_to_id.get
    known_ids: list[int] = []
    known_ids_append = known_ids.append
    n_known_derived = 0
    total_derived = len(derived_order)
    for k, d in facts.items():
        ki = k2i_get(k)
        if ki is None:
            continue
        known_val[ki] = 1 if d.value else 0
        known_rank[ki] = rank_get(d.status, -1)
        known_st[ki] = d.status
        known_ids_append(ki)
    if total_derived == 0:
        return {}
    has_deferred = any(cl_def)
    out: dict[int, Derivation] = {}
    levels = sorted(STATUS_RANK, key=lambda s: -STATUS_RANK[s])
    for level in levels:
        threshold = STATUS_RANK[level]
        for phase in (0, 1):
            if n_known_derived == total_derived:
                return out
            if phase and not has_deferred:
                continue
            unknown = list(clause_lens)
            blocked = list(phase_blocked[(level, phase)])
            blk_unk = list(blk_pref_len)
            blk_blk = [False] * len(blk_pref_len) if phase else list(blk_def)
            init_ready: list[int] = list(unit_init)
            init_append = init_ready.append
            init_blk_ready: list[tuple[int, int, int, bool]] = []
            init_blk_append = init_blk_ready.append

            def _prop_key(
                ki: int,
                ready_list: list[int],
                blk_ready_list: list[tuple[int, int, int, bool]],
                known_rank=known_rank,
                known_val=known_val,
                threshold=threshold,
                phase=phase,
                blocked=blocked,
                unknown=unknown,
                blk_blk=blk_blk,
                blk_unk=blk_unk,
                blk_tails=blk_tails,
                occ_pos_nd=occ_pos_nd,
                occ_neg_nd=occ_neg_nd,
                occ_pos_df=occ_pos_df,
                occ_neg_df=occ_neg_df,
                blk_pos_nd=blk_pos_nd,
                blk_neg_nd=blk_neg_nd,
                blk_pos_df=blk_pos_df,
                blk_neg_df=blk_neg_df,
                tail_pos_nd=tail_pos_nd,
                tail_neg_nd=tail_neg_nd,
                tail_pos_df=tail_pos_df,
                tail_neg_df=tail_neg_df,
            ) -> None:
                r_app = ready_list.append
                br_app = blk_ready_list.append
                if known_rank[ki] < threshold:
                    for j in occ_pos_nd[ki]:
                        blocked[j] = True
                    for j in occ_neg_nd[ki]:
                        blocked[j] = True
                    for b in blk_pos_nd[ki]:
                        blk_blk[b] = True
                    for b in blk_neg_nd[ki]:
                        blk_blk[b] = True
                    if phase:
                        for j in occ_pos_df[ki]:
                            blocked[j] = True
                        for j in occ_neg_df[ki]:
                            blocked[j] = True
                        for b in blk_pos_df[ki]:
                            blk_blk[b] = True
                        for b in blk_neg_df[ki]:
                            blk_blk[b] = True
                elif known_val[ki]:
                    for j in occ_pos_nd[ki]:
                        blocked[j] = True
                    for j in occ_neg_nd[ki]:
                        if not blocked[j]:
                            u = unknown[j] - 1
                            unknown[j] = u
                            if u == 1:
                                r_app(j)
                    for b in blk_pos_nd[ki]:
                        blk_blk[b] = True
                    for b in blk_neg_nd[ki]:
                        if not blk_blk[b]:
                            u = blk_unk[b] - 1
                            blk_unk[b] = u
                            if u == 1:
                                for j, tk, tv in blk_tails[b]:
                                    if not blocked[j] and known_val[tk] == (0 if tv else 1) and known_rank[tk] >= threshold:
                                        br_app((b, j, tk, tv))
                            elif u == 0:
                                for j, tk, tv in blk_tails[b]:
                                    if not blocked[j] and known_val[tk] < 0:
                                        br_app((b, j, tk, tv))
                    for b, j in tail_neg_nd[ki]:
                        if not blk_blk[b] and blk_unk[b] == 1 and not blocked[j]:
                            br_app((b, j, ki, False))
                    if phase:
                        for j in occ_pos_df[ki]:
                            blocked[j] = True
                        for j in occ_neg_df[ki]:
                            if not blocked[j]:
                                u = unknown[j] - 1
                                unknown[j] = u
                                if u == 1:
                                    r_app(j)
                        for b in blk_pos_df[ki]:
                            blk_blk[b] = True
                        for b in blk_neg_df[ki]:
                            if not blk_blk[b]:
                                u = blk_unk[b] - 1
                                blk_unk[b] = u
                                if u == 1:
                                    for j, tk, tv in blk_tails[b]:
                                        if not blocked[j] and known_val[tk] == (0 if tv else 1) and known_rank[tk] >= threshold:
                                            br_app((b, j, tk, tv))
                                elif u == 0:
                                    for j, tk, tv in blk_tails[b]:
                                        if not blocked[j] and known_val[tk] < 0:
                                            br_app((b, j, tk, tv))
                        for b, j in tail_neg_df[ki]:
                            if not blk_blk[b] and blk_unk[b] == 1 and not blocked[j]:
                                br_app((b, j, ki, False))
                else:
                    for j in occ_neg_nd[ki]:
                        blocked[j] = True
                    for j in occ_pos_nd[ki]:
                        if not blocked[j]:
                            u = unknown[j] - 1
                            unknown[j] = u
                            if u == 1:
                                r_app(j)
                    for b in blk_neg_nd[ki]:
                        blk_blk[b] = True
                    for b in blk_pos_nd[ki]:
                        if not blk_blk[b]:
                            u = blk_unk[b] - 1
                            blk_unk[b] = u
                            if u == 1:
                                for j, tk, tv in blk_tails[b]:
                                    if not blocked[j] and known_val[tk] == (0 if tv else 1) and known_rank[tk] >= threshold:
                                        br_app((b, j, tk, tv))
                            elif u == 0:
                                for j, tk, tv in blk_tails[b]:
                                    if not blocked[j] and known_val[tk] < 0:
                                        br_app((b, j, tk, tv))
                    for b, j in tail_pos_nd[ki]:
                        if not blk_blk[b] and blk_unk[b] == 1 and not blocked[j]:
                            br_app((b, j, ki, True))
                    if phase:
                        for j in occ_neg_df[ki]:
                            blocked[j] = True
                        for j in occ_pos_df[ki]:
                            if not blocked[j]:
                                u = unknown[j] - 1
                                unknown[j] = u
                                if u == 1:
                                    r_app(j)
                        for b in blk_neg_df[ki]:
                            blk_blk[b] = True
                        for b in blk_pos_df[ki]:
                            if not blk_blk[b]:
                                u = blk_unk[b] - 1
                                blk_unk[b] = u
                                if u == 1:
                                    for j, tk, tv in blk_tails[b]:
                                        if not blocked[j] and known_val[tk] == (0 if tv else 1) and known_rank[tk] >= threshold:
                                            br_app((b, j, tk, tv))
                                elif u == 0:
                                    for j, tk, tv in blk_tails[b]:
                                        if not blocked[j] and known_val[tk] < 0:
                                            br_app((b, j, tk, tv))
                        for b, j in tail_pos_df[ki]:
                            if not blk_blk[b] and blk_unk[b] == 1 and not blocked[j]:
                                br_app((b, j, ki, True))

            for ki in known_ids:
                _prop_key(ki, init_ready, init_blk_ready)
            # best[k] = (dp, is_def, n_sec, n_prem, pos_tup, tid, j, target_v, pk_or_neg1, premises_or_None)
            best: dict[int, list] = {}
            best_get = best.get
            first: dict[int, int] = {}
            first_get = first.get

            def _make_premises(j: int, k: int, target_v: bool, pk: int) -> tuple:
                if pk >= 0:
                    il = int_lits[j]
                    pv = not (il[1][1] if il[1][0] == pk else il[0][1])
                    ps, pp = id_to_key[pk]
                    return ((subj_of[ps], pp, pv),) if subj_of is not None else ((ps, pp, pv),)
                lits = clauses[j][2]
                target_s, target_p = id_to_key[k]
                if subj_of is not None:
                    return tuple((subj_of[a], b, not w) for a, b, w in lits if (a, b, w) != (target_s, target_p, target_v))
                return tuple((a, b, not w) for a, b, w in lits if (a, b, w) != (target_s, target_p, target_v))

            def consider(
                j: int,
                int_lits=int_lits,
                known_val=known_val,
                target_val=target_val,
                depth=depth,
                cl_def=cl_def,
                is_sec_i=is_sec_i,
                pos_i=pos_i,
                cl_tid=cl_tid,
                best=best,
                best_get=best_get,
                first=first,
                first_get=first_get,
                _make_premises=_make_premises,
            ) -> None:
                il = int_lits[j]
                n_lits = len(il)
                if n_lits == 2:
                    k0, v0 = il[0]
                    k1, v1 = il[1]
                    if known_val[k0] < 0:
                        k = k0
                        target_v = v0
                        pk = k1
                    else:
                        k = k1
                        target_v = v1
                        pk = k0
                    if target_val[k] != target_v:
                        return
                    fk = first_get(k)
                    if fk is None or j < fk:
                        first[k] = j
                    dp = 1 + depth[pk]
                    old = best_get(k)
                    if old is None:
                        best[k] = [dp, cl_def[j], is_sec_i[pk], 1, (pos_i[pk],), cl_tid[j], j, target_v, pk, None]
                        return
                    if dp > old[0]:
                        return
                    is_def = cl_def[j]
                    if dp == old[0]:
                        if is_def > old[1]:
                            return
                        n_sec = is_sec_i[pk]
                        if is_def == old[1]:
                            if n_sec > old[2]:
                                return
                            if n_sec == old[2]:
                                if 1 > old[3]:
                                    return
                                if 1 == old[3]:
                                    pos_p = pos_i[pk]
                                    old_pos0 = old[4][0]
                                    if pos_p > old_pos0:
                                        return
                                    if pos_p == old_pos0:
                                        tid = cl_tid[j]
                                        if tid > old[5]:
                                            return
                                        if tid == old[5]:
                                            old_prem = old[9]
                                            if old_prem is None:
                                                old_prem = _make_premises(old[6], k, old[7], old[8])
                                                old[9] = old_prem
                                            new_prem = _make_premises(j, k, target_v, pk)
                                            if new_prem > old_prem or (new_prem == old_prem and j >= old[6]):
                                                return
                                            best[k] = [dp, is_def, n_sec, 1, (pos_p,), tid, j, target_v, pk, new_prem]
                                            return
                        best[k] = [dp, is_def, n_sec, 1, (pos_i[pk],), cl_tid[j], j, target_v, pk, None]
                        return
                    best[k] = [dp, is_def, is_sec_i[pk], 1, (pos_i[pk],), cl_tid[j], j, target_v, pk, None]
                    return
                if n_lits == 3:
                    k0, v0 = il[0]
                    k1, v1 = il[1]
                    k2, v2 = il[2]
                    if known_val[k0] < 0:
                        k, target_v, ka, kb = k0, v0, k1, k2
                    elif known_val[k1] < 0:
                        k, target_v, ka, kb = k1, v1, k0, k2
                    elif known_val[k2] < 0:
                        k, target_v, ka, kb = k2, v2, k0, k1
                    else:
                        return
                    if target_val[k] != target_v:
                        return
                    fk = first_get(k)
                    if fk is None or j < fk:
                        first[k] = j
                    da = depth[ka]
                    db = depth[kb]
                    dp = 1 + (da if da >= db else db)
                    old = best_get(k)
                    is_def = cl_def[j]
                    n_sec = is_sec_i[ka] + is_sec_i[kb]
                    if old is not None:
                        if dp > old[0]:
                            return
                        if dp == old[0]:
                            if is_def > old[1]:
                                return
                            if is_def == old[1]:
                                if n_sec > old[2]:
                                    return
                                if n_sec == old[2] and 2 > old[3]:
                                    return
                    pa = pos_i[ka]
                    pb = pos_i[kb]
                    pos_tup = (pa, pb) if pa <= pb else (pb, pa)
                    tid = cl_tid[j]
                    if old is not None and dp == old[0] and is_def == old[1] and n_sec == old[2] and 2 == old[3]:
                        if pos_tup > old[4]:
                            return
                        if pos_tup == old[4]:
                            if tid > old[5]:
                                return
                            if tid == old[5]:
                                old_prem = old[9]
                                if old_prem is None:
                                    old_prem = _make_premises(old[6], k, old[7], old[8])
                                    old[9] = old_prem
                                new_prem = _make_premises(j, k, target_v, -1)
                                if new_prem > old_prem or (new_prem == old_prem and j >= old[6]):
                                    return
                                best[k] = [dp, is_def, n_sec, 2, pos_tup, tid, j, target_v, -1, new_prem]
                                return
                    best[k] = [dp, is_def, n_sec, 2, pos_tup, tid, j, target_v, -1, None]
                    return
                k = -1
                target_v = False
                max_dp = 0
                n_sec = 0
                for ki, lv in il:
                    if known_val[ki] < 0:
                        k = ki
                        target_v = lv
                    else:
                        d_lk = depth[ki]
                        if d_lk > max_dp:
                            max_dp = d_lk
                        n_sec += is_sec_i[ki]
                if k < 0 or target_val[k] != target_v:
                    return
                fk = first_get(k)
                if fk is None or j < fk:
                    first[k] = j
                dp = 1 + max_dp
                old = best_get(k)
                is_def = cl_def[j]
                n_prem = n_lits - 1
                if old is not None:
                    if dp > old[0]:
                        return
                    if dp == old[0]:
                        if is_def > old[1]:
                            return
                        if is_def == old[1]:
                            if n_sec > old[2]:
                                return
                            if n_sec == old[2] and n_prem > old[3]:
                                return
                if n_prem == 0:
                    pos_tup: tuple[int, ...] = ()
                elif n_prem == 1:
                    pos_tup = tuple(pos_i[ki] for ki, lv in il if ki != k or lv != target_v)
                else:
                    pos_tup = tuple(sorted(pos_i[ki] for ki, lv in il if ki != k or lv != target_v))
                tid = cl_tid[j]
                if old is not None and dp == old[0] and is_def == old[1] and n_sec == old[2] and n_prem == old[3]:
                    if pos_tup > old[4]:
                        return
                    if pos_tup == old[4]:
                        if tid > old[5]:
                            return
                        if tid == old[5]:
                            old_prem = old[9]
                            if old_prem is None:
                                old_prem = _make_premises(old[6], k, old[7], old[8])
                                old[9] = old_prem
                            new_prem = _make_premises(j, k, target_v, -1)
                            if new_prem > old_prem or (new_prem == old_prem and j >= old[6]):
                                return
                            best[k] = [dp, is_def, n_sec, n_prem, pos_tup, tid, j, target_v, -1, new_prem]
                            return
                best[k] = [dp, is_def, n_sec, n_prem, pos_tup, tid, j, target_v, -1, None]

            for j in init_ready:
                if not blocked[j] and unknown[j] == 1:
                    consider(j)
            for b, j, tk, tv in init_blk_ready:
                if not blk_blk[b] and not blocked[j]:
                    u = blk_unk[b]
                    if (u == 0 and known_val[tk] < 0) or (u == 1 and known_val[tk] == (0 if tv else 1) and known_rank[tk] >= threshold):
                        consider(j)
            while True:
                if n_known_derived == total_derived:
                    return out
                if not best:
                    break
                least = min(entry[0] for entry in best.values())
                chosen = sorted((first[k], k) for k, entry in best.items() if entry[0] == least)
                ready: list[int] = []
                blk_ready: list[tuple[int, int, int, bool]] = []
                for _, k in chosen:
                    entry = best.pop(k)
                    del first[k]
                    tid = entry[5]
                    j = entry[6]
                    target_v = entry[7]
                    pk = entry[8]
                    premises = entry[9]
                    if premises is None:
                        premises = _make_premises(j, k, target_v, pk)
                    st = clauses[j][1]
                    st_r = cl_rank[j]
                    if pk >= 0:
                        pr = known_rank[pk]
                        if pr < st_r:
                            st = known_st[pk]
                            st_r = pr
                    else:
                        for ki, lv in int_lits[j]:
                            if ki == k and lv == target_v:
                                continue
                            pr = known_rank[ki]
                            if pr < st_r:
                                st = known_st[ki]
                                st_r = pr
                    d = Derivation(target_v, st, tid, premises)
                    out[k] = d
                    known_val[k] = 1 if target_v else 0
                    known_rank[k] = st_r
                    known_st[k] = st
                    depth[k] = least
                    known_ids_append(k)
                    n_known_derived += 1
                    _prop_key(k, ready, blk_ready)
                for j in ready:
                    if not blocked[j] and unknown[j] == 1:
                        consider(j)
                for b, j, tk, tv in blk_ready:
                    if not blk_blk[b] and not blocked[j]:
                        u = blk_unk[b]
                        if (u == 0 and known_val[tk] < 0) or (u == 1 and known_val[tk] == (0 if tv else 1) and known_rank[tk] >= threshold):
                            consider(j)
    return out


#: Whether :func:`_combine` grounds the theorems and propagates with the Rust kernel
#: (``_query.TheoryTable``) rather than :func:`_implication_ground_with_est`,
#: :func:`_transfer_ground_with_est`, :func:`_unit_propagate` and :func:`_preferred_derivations`,
#: its reference implementation. The two give the same rows (``tests/test_native_propagation.py``).
NATIVE_PROPAGATION = hasattr(_query, "TheoryTable")

#: Whether a row the kernel derives makes its derivations only when they are read (:class:`Row`)
LAZY_ROWS = hasattr(_query, "RowResult")


def _python_structures(c: Content, clauses: list[GroundClause], deferred: frozenset[str],
                       base_int: tuple | None = None, base_offset: int = 0) -> tuple:
    """The structures the reference implementation uses for these clauses."""
    secondary = frozenset(c.secondary_properties)
    position = {p: i for i, p in enumerate(c.property_order)}
    n_pos = len(position)
    pos_get = position.get
    if base_int is not None:
        (
            base_k2i, base_i2k, base_il, base_sec, base_pos_i, base_rank, base_def, base_tid,
            b_occ_p_nd, b_occ_n_nd, b_occ_p_df, b_occ_n_df,
            b_blk_len, b_blk_def, b_blk_tails,
            b_blk_p_nd, b_blk_n_nd, b_blk_p_df, b_blk_n_df,
            b_tail_p_nd, b_tail_n_nd, b_tail_p_df, b_tail_n_df,
        ) = base_int
        key_to_id = dict(base_k2i)
        id_to_key = list(base_i2k)
        is_sec_i = list(base_sec)
        pos_i = list(base_pos_i)
        occ_pos_nd: list[list[int]] = list(b_occ_p_nd)
        occ_neg_nd: list[list[int]] = list(b_occ_n_nd)
        occ_pos_df: list[list[int]] = list(b_occ_p_df)
        occ_neg_df: list[list[int]] = list(b_occ_n_df)
        blk_pref_len = list(b_blk_len)
        blk_def = list(b_blk_def)
        blk_tails = list(b_blk_tails)
        blk_pos_nd: list[list[int]] = list(b_blk_p_nd)
        blk_neg_nd: list[list[int]] = list(b_blk_n_nd)
        blk_pos_df: list[list[int]] = list(b_blk_p_df)
        blk_neg_df: list[list[int]] = list(b_blk_n_df)
        tail_pos_nd: list[list[tuple[int, int]]] = list(b_tail_p_nd)
        tail_neg_nd: list[list[tuple[int, int]]] = list(b_tail_n_nd)
        tail_pos_df: list[list[tuple[int, int]]] = list(b_tail_p_df)
        tail_neg_df: list[list[tuple[int, int]]] = list(b_tail_n_df)
        n_base_keys = len(base_i2k)
        copied: list[set[int]] = [set() for _ in range(12)]
    else:
        key_to_id = {}
        id_to_key = []
        is_sec_i = []
        pos_i = []
        occ_pos_nd = []
        occ_neg_nd = []
        occ_pos_df = []
        occ_neg_df = []
        blk_pref_len = []
        blk_def = []
        blk_tails = []
        blk_pos_nd = []
        blk_neg_nd = []
        blk_pos_df = []
        blk_neg_df = []
        tail_pos_nd = []
        tail_neg_nd = []
        tail_pos_df = []
        tail_neg_df = []
        n_base_keys = 0
        copied = [set() for _ in range(12)]

    k2i_get = key_to_id.get
    clause_lens: list[int] = []
    unit_init: list[int] = []
    int_lits: list[tuple[tuple[int, bool], ...]] = []
    ranks: list[int] = []
    in_deferred: list[bool] = []
    tids: list[str] = []
    rank_get = STATUS_RANK.get
    cl_append = clause_lens.append
    ui_append = unit_init.append
    il_append = int_lits.append
    rk_append = ranks.append
    df_append = in_deferred.append
    td_append = tids.append
    i2k_append = id_to_key.append
    sec_append = is_sec_i.append
    posi_append = pos_i.append
    for j, (tid, status, lits) in enumerate(clauses):
        cl_idx = base_offset + j
        n_l = len(lits)
        cl_append(n_l)
        if n_l <= 1:
            ui_append(cl_idx)
        rk_append(rank_get(status, -1))
        df_append(tid in deferred)
        td_append(tid)
        if n_l == 2:
            s0, p0, v0 = lits[0]
            k0 = (s0, p0)
            ki0 = k2i_get(k0)
            if ki0 is None:
                ki0 = len(id_to_key)
                key_to_id[k0] = ki0
                i2k_append(k0)
                sec_append(1 if p0 in secondary else 0)
                posi_append(pos_get(p0, n_pos))
                occ_pos_nd.append([]); occ_neg_nd.append([])
                occ_pos_df.append([]); occ_neg_df.append([])
                blk_pos_nd.append([]); blk_neg_nd.append([])
                blk_pos_df.append([]); blk_neg_df.append([])
                tail_pos_nd.append([]); tail_neg_nd.append([])
                tail_pos_df.append([]); tail_neg_df.append([])
            s1, p1, v1 = lits[1]
            k1 = (s1, p1)
            ki1 = k2i_get(k1)
            if ki1 is None:
                ki1 = len(id_to_key)
                key_to_id[k1] = ki1
                i2k_append(k1)
                sec_append(1 if p1 in secondary else 0)
                posi_append(pos_get(p1, n_pos))
                occ_pos_nd.append([]); occ_neg_nd.append([])
                occ_pos_df.append([]); occ_neg_df.append([])
                blk_pos_nd.append([]); blk_neg_nd.append([])
                blk_pos_df.append([]); blk_neg_df.append([])
                tail_pos_nd.append([]); tail_neg_nd.append([])
                tail_pos_df.append([]); tail_neg_df.append([])
            il_append(((ki0, v0), (ki1, v1)))
        else:
            il_list = []
            for s, p, v in lits:
                k = (s, p)
                ki = k2i_get(k)
                if ki is None:
                    ki = len(id_to_key)
                    key_to_id[k] = ki
                    i2k_append(k)
                    sec_append(1 if p in secondary else 0)
                    posi_append(pos_get(p, n_pos))
                    occ_pos_nd.append([]); occ_neg_nd.append([])
                    occ_pos_df.append([]); occ_neg_df.append([])
                    blk_pos_nd.append([]); blk_neg_nd.append([])
                    blk_pos_df.append([]); blk_neg_df.append([])
                    tail_pos_nd.append([]); tail_neg_nd.append([])
                    tail_pos_df.append([]); tail_neg_df.append([])
                il_list.append((ki, v))
            il_append(tuple(il_list))

    c0, c1, c2, c3, c4, c5, c6, c7, c8, c9, c10, c11 = copied

    # Group consecutive clauses with identical prefix (lits[:-1]) and deferred flag into blocks
    # so shared premises are watched once per block instead of once per clause.
    m_cl = len(clauses)
    idx = 0
    while idx < m_cl:
        il = int_lits[idx]
        n_l = len(il)
        is_d = in_deferred[idx]
        if n_l >= 2 and idx + 1 < m_cl:
            il_next = int_lits[idx + 1]
            if len(il_next) == n_l and in_deferred[idx + 1] == is_d and il_next[:-1] == il[:-1]:
                pref = il[:-1]
                pref_keys = {ki for ki, _ in pref}
                if len(pref_keys) == n_l - 1 and il[-1][0] not in pref_keys and il_next[-1][0] not in pref_keys:
                    end = idx + 2
                    while (
                        end < m_cl
                        and len(int_lits[end]) == n_l
                        and in_deferred[end] == is_d
                        and int_lits[end][:-1] == pref
                        and int_lits[end][-1][0] not in pref_keys
                    ):
                        end += 1
                    b = len(blk_pref_len)
                    blk_pref_len.append(n_l - 1)
                    blk_def.append(is_d)
                    tails = []
                    tp_arr, tp_c = (tail_pos_df, c10) if is_d else (tail_pos_nd, c8)
                    tn_arr, tn_c = (tail_neg_df, c11) if is_d else (tail_neg_nd, c9)
                    for k_off in range(idx, end):
                        cl_idx = base_offset + k_off
                        tk, tv = int_lits[k_off][-1]
                        tails.append((cl_idx, tk, tv))
                        if tv:
                            if tk < n_base_keys and tk not in tp_c:
                                tp_arr[tk] = list(tp_arr[tk])
                                tp_c.add(tk)
                            tp_arr[tk].append((b, cl_idx))
                        else:
                            if tk < n_base_keys and tk not in tn_c:
                                tn_arr[tk] = list(tn_arr[tk])
                                tn_c.add(tk)
                            tn_arr[tk].append((b, cl_idx))
                    blk_tails.append(tuple(tails))
                    bp_arr, bp_c = (blk_pos_df, c6) if is_d else (blk_pos_nd, c4)
                    bn_arr, bn_c = (blk_neg_df, c7) if is_d else (blk_neg_nd, c5)
                    for ki, v in pref:
                        if v:
                            if ki < n_base_keys and ki not in bp_c:
                                bp_arr[ki] = list(bp_arr[ki])
                                bp_c.add(ki)
                            bp_arr[ki].append(b)
                        else:
                            if ki < n_base_keys and ki not in bn_c:
                                bn_arr[ki] = list(bn_arr[ki])
                                bn_c.add(ki)
                            bn_arr[ki].append(b)
                    idx = end
                    continue
        cl_idx = base_offset + idx
        if is_d:
            for ki, v in il:
                if v:
                    if ki < n_base_keys and ki not in c2:
                        occ_pos_df[ki] = list(occ_pos_df[ki])
                        c2.add(ki)
                    occ_pos_df[ki].append(cl_idx)
                else:
                    if ki < n_base_keys and ki not in c3:
                        occ_neg_df[ki] = list(occ_neg_df[ki])
                        c3.add(ki)
                    occ_neg_df[ki].append(cl_idx)
        else:
            for ki, v in il:
                if v:
                    if ki < n_base_keys and ki not in c0:
                        occ_pos_nd[ki] = list(occ_pos_nd[ki])
                        c0.add(ki)
                    occ_pos_nd[ki].append(cl_idx)
                else:
                    if ki < n_base_keys and ki not in c1:
                        occ_neg_nd[ki] = list(occ_neg_nd[ki])
                        c1.add(ki)
                    occ_neg_nd[ki].append(cl_idx)
        idx += 1

    phase_blocked = {}
    for level, threshold in STATUS_RANK.items():
        by_rank = [r < threshold for r in ranks]
        phase_blocked[(level, 1)] = by_rank
        phase_blocked[(level, 0)] = [b or d for b, d in zip(by_rank, in_deferred)]
    if base_int is not None:
        int_struct = (
            key_to_id, id_to_key, base_il + int_lits, is_sec_i, pos_i,
            base_rank + ranks, base_def + in_deferred, base_tid + tids,
            occ_pos_nd, occ_neg_nd, occ_pos_df, occ_neg_df,
            blk_pref_len, blk_def, blk_tails,
            blk_pos_nd, blk_neg_nd, blk_pos_df, blk_neg_df,
            tail_pos_nd, tail_neg_nd, tail_pos_df, tail_neg_df,
        )
    else:
        int_struct = (
            key_to_id, id_to_key, int_lits, is_sec_i, pos_i,
            ranks, in_deferred, tids,
            occ_pos_nd, occ_neg_nd, occ_pos_df, occ_neg_df,
            blk_pref_len, blk_def, blk_tails,
            blk_pos_nd, blk_neg_nd, blk_pos_df, blk_neg_df,
            tail_pos_nd, tail_neg_nd, tail_pos_df, tail_neg_df,
        )
    return int_struct, clause_lens, None, phase_blocked, unit_init, secondary, deferred, position


def _phase_blocks(clause: GroundClause, threshold: int, phase: int, deferred: frozenset[str]) -> bool:
    """Whether :func:`_preferred_derivations` leaves the clause out at a status and phase."""
    return not (clause[1] in STATUS_RANK and STATUS_RANK[clause[1]] >= threshold
                and (phase or clause[0] not in deferred))


class _AllEstablished(dict):
    """The side conditions of a subject of which every one is established (Lean-verified)."""

    def get(self, key, default=None):
        return "lean"


#: the length given to a clause that is not there, which no count of its literals reaches
_NO_CLAUSE = 1 << 60


def _python_ground(c: Content, axioms: tuple[str, ...], operator: str | None, arg_roles: Sequence[str],
                   induced: bool, subject: str, est_r: Mapping[str, str],
                   est_by_role: Mapping[str, Mapping[str, str]]) -> list[GroundClause]:
    """The clauses of the reference implementation for a subject, in order."""
    theorems = c.implications(axioms)
    if induced:
        theorems += induced_implications(c, axioms, subject)
    clauses = _implication_ground_with_est(theorems, "_r", est_r)
    if operator is not None:
        clauses += _transfer_ground_with_est(c.transfers(operator, axioms), "_r", arg_roles, est_by_role)
    return clauses


def _python_shared(c: Content, axioms: tuple[str, ...], operator: str | None, arg_roles: Sequence[str],
                   induced: bool) -> tuple | None:
    """What the clause sets of every subject of a kind share (same axioms, operator and roles of
    the arguments): the clauses there would be if every side condition were established and no
    characterisation listed the subject, with their structures, and where the clauses are that a
    subject may lack or have with another status: ``varying`` holds (theorem, whether a transfer,
    first clause, number of clauses) for the theorems with side conditions, ``of_space`` the
    clauses induced by the characterisations that list each space. ``None`` where a status has
    no rank (each clause set is then made on its own).

    The clauses of the implications come first and are the same for every operator, so they and
    their structures are made once for the axioms, and a kind adds those of its transfers."""
    cache = c._combine_cache
    key = (len(c.theorems), len(c.properties), axioms, operator, tuple(arg_roles), induced, "python-shared")
    if key in cache:
        return cache[key]
    everything = _AllEstablished()
    def_key = (len(c.theorems), "python-deferred")
    deferred = cache.get(def_key)
    if deferred is None:
        deferred = cache[def_key] = frozenset(t.id for t in c.theorems.values() if t.kind == "characterisation")
    of_all = key[:3] + (None, (), induced, "python-shared")
    try:
        if of_all not in cache:
            clauses: list[GroundClause] = []
            varying: list[tuple[Theorem, bool, int, int]] = []
            of_space: dict[str, list[int]] = {}
            theorems = c.implications(axioms)
            own = len(theorems)
            if induced:
                theorems += induced_implications(c, axioms)
            ranks = STATUS_RANK
            gk, ck = _ROLE_GROUND_KEYS["_r"]
            for i, t in enumerate(theorems):
                conds = t.conditions
                if not conds:
                    td = t.__dict__
                    g = td.get(gk)
                    if g is None:
                        st = t.status
                        status = st if st in ranks else weakest([st, weakest([])])
                        lits = td.get(ck)
                        if lits is None:
                            lits = td[ck] = tuple([("_r", p, v) for p, v in t.implication_clause()])
                        g = td[gk] = (t.id, status, lits)
                    if i >= own:
                        cl_idx = len(clauses)
                        for sid in t.spaces:
                            of_space.setdefault(sid, []).append(cl_idx)
                    clauses.append(g)
                else:
                    ground = _implication_ground_with_est((t,), "_r", everything)
                    varying.append((t, False, len(clauses), len(ground)))
                    if i >= own:
                        for sid in t.spaces:
                            of_space.setdefault(sid, []).extend(range(len(clauses), len(clauses) + len(ground)))
                    clauses += ground
            cache[of_all] = (clauses, varying, of_space, *_python_structures(c, clauses, deferred))
        shared = cache[of_all]
        if operator is not None and shared is not None:
            clauses, varying, of_space, int_struct, clause_lens, packed_lits, phase_blocked, unit_init, *rest = shared
            more: list[GroundClause] = []
            varying = list(varying)
            all_established = {role: everything for role in ("_r", *arg_roles)}
            for t in c.transfers(operator, axioms):
                ground = _transfer_ground_with_est((t,), "_r", arg_roles, all_established)
                if t.conditions:
                    varying.append((t, True, len(clauses) + len(more), len(ground)))
                more += ground
            n = len(clauses)
            int_full, lens_more, _, blocked_more, unit_more, *_ = _python_structures(
                c, more, deferred, base_int=int_struct, base_offset=n
            )
            shared = (clauses + more, varying, of_space, int_full, clause_lens + lens_more,
                      None,
                      {at: blocked + blocked_more[at] for at, blocked in phase_blocked.items()},
                      unit_init + unit_more, *rest)
    except KeyError:
        shared = None
    cache[key] = shared
    return shared


class _LazyPhaseBlocked:
    """Per-(level, phase) blocked-clause vectors derived lazily from a shared base + small overrides."""

    __slots__ = ("_base", "_restated", "_absent", "_deferred", "_cache")

    def __init__(self, base: Mapping[tuple[str, int], list[bool]], restated: dict[int, GroundClause],
                 absent: list[int], deferred: frozenset[str]) -> None:
        self._base = base
        self._restated = restated
        self._absent = absent
        self._deferred = deferred
        self._cache: dict[tuple[str, int], list[bool]] = {}

    def __getitem__(self, key: tuple[str, int]) -> list[bool]:
        hit = self._cache.get(key)
        if hit is not None:
            return hit
        level, phase = key
        threshold = STATUS_RANK[level]
        blocked = list(self._base[key])
        if self._restated:
            deferred = self._deferred
            ranks = STATUS_RANK
            if phase:
                for j, clause in self._restated.items():
                    st = clause[1]
                    blocked[j] = not (st in ranks and ranks[st] >= threshold)
            else:
                for j, clause in self._restated.items():
                    st = clause[1]
                    blocked[j] = not (st in ranks and ranks[st] >= threshold and clause[0] not in deferred)
        if self._absent:
            for j in self._absent:
                blocked[j] = True
        self._cache[key] = blocked
        return blocked

    def items(self):
        return [(key, self[key]) for key in self._base]


def _python_clause_set(c: Content, axioms: tuple[str, ...], operator: str | None, arg_roles: Sequence[str],
                       induced: bool, subject: str, est_r: Mapping[str, str],
                       est_by_role: Mapping[str, Mapping[str, str]]) -> tuple:
    """The clauses of the reference implementation for a subject (:func:`_python_ground`) with
    their structures. The clause sets of one kind differ in few clauses, so they are those of the
    kind (:func:`_python_shared`), each clause at its place there, with the status it has for
    this subject; a clause the subject lacks stays in the list and is never used (its length is
    ``_NO_CLAUSE`` and every phase leaves it out). What the subject does not change is shared."""
    shared = _python_shared(c, axioms, operator, arg_roles, induced)
    if shared is None:
        clauses = _python_ground(c, axioms, operator, arg_roles, induced, subject, est_r, est_by_role)
        deferred = frozenset(t.id for t in c.theorems.values() if t.kind == "characterisation")
        int_struct, clause_lens, packed_lits, phase_blocked, unit_init, secondary, deferred, position = (
            _python_structures(c, clauses, deferred)
        )
        return clauses, (None, None, unit_init, int_struct), clause_lens, packed_lits, phase_blocked, secondary, deferred, position
    clauses, varying, of_space, int_struct, clause_lens, packed_lits, phase_blocked, unit_init, secondary, deferred, position = shared
    absent: list[int] = []
    restated: dict[int, GroundClause] = {}
    for t, transfer, start, n in varying:
        if transfer:
            ground = _transfer_ground_with_est((t,), "_r", arg_roles, est_by_role)
        else:
            ground = _implication_ground_with_est((t,), "_r", est_r)
        i = 0
        for j in range(start, start + n):
            if i < len(ground) and ground[i][2] == clauses[j][2]:
                if ground[i][1] != clauses[j][1]:
                    restated[j] = ground[i]
                i += 1
            else:
                absent.append(j)
        if i != len(ground):
            raise AssertionError(f"{t.id}: a clause that is not among those of its kind")
    if induced:
        for j in of_space.get(_COPY_SUFFIX_RE.sub("", subject), ()):
            absent.append(j)
            restated.pop(j, None)
    if absent or restated:
        if restated:
            clauses = list(clauses)
            cl_rank = list(int_struct[5])
            rank_get = STATUS_RANK.get
            for j, clause in restated.items():
                clauses[j] = clause
                cl_rank[j] = rank_get(clause[1], -1)
            int_struct = (*int_struct[:5], cl_rank, *int_struct[6:])
        if absent:
            clause_lens = list(clause_lens)
            for j in absent:
                clause_lens[j] = _NO_CLAUSE
            if unit_init:
                absent_set = set(absent)
                unit_init = [j for j in unit_init if j not in absent_set]
        phase_blocked = _LazyPhaseBlocked(phase_blocked, restated, absent, deferred)
    return clauses, (None, None, unit_init, int_struct), clause_lens, packed_lits, phase_blocked, secondary, deferred, position


#: how many grounded theories :func:`_combine` keeps (each is a few megabytes, and grounding one
#: takes milliseconds): one for each kind of subject, an operator with the roles of its
#: arguments, of which a content has a few dozen
_GROUNDINGS_KEPT = 512


#: Process-wide base `TheoryTable` cache keyed by `(id(theorems), len(theorems), id(properties),
#: len(properties), id(property_order), len(property_order))` so `dataclasses.replace(content)`
#: clones the compiled Rust base table in ~0.3ms instead of rebuilding from 10k theorems.
_THEORY_TABLE_BASE_CACHE: dict[tuple, tuple] = {}
#: Process-wide induced-table cache (when theorems, properties, property_order, and every
#: characterisation space + its transitive construction arguments are unchanged by identity).
_THEORY_TABLE_INDUCED_CACHE: dict[tuple, tuple] = {}


def _char_dep_space_ids(c: Content) -> tuple[str, ...]:
    """Space ids whose definitions affect `induced_clauses(c)` (characterisation spaces and
    their transitive construction argument spaces)."""
    seen: dict[str, None] = {}
    stack = [
        s
        for t in c.theorems.values()
        if t.kind == "characterisation" and t.status in STATUS_RANK and t.spaces
        for s in t.spaces
    ]
    while stack:
        sid = stack.pop()
        if sid in seen:
            continue
        seen[sid] = None
        sp = c.spaces.get(sid)
        if sp is not None and sp.args:
            for a in sp.args:
                if a not in seen:
                    stack.append(a)
    return tuple(seen)


def _char_dep_snapshot(c: Content, dep_ids: tuple[str, ...]) -> tuple:
    return tuple(
        (
            sid,
            sp,
            dict(sp.values) if sp is not None else None,
            dict(sp.conditions) if sp is not None else None,
            sp.operator if sp is not None else None,
            sp.args if sp is not None else None,
            sp.family if sp is not None else None,
            sp.requires if sp is not None else None,
        )
        for sid in dep_ids
        for sp in (c.spaces.get(sid),)
    )


def _char_dep_matches(c: Content, snap: tuple) -> bool:
    for sid, sp, vals, conds, op, args, fam, reqs in snap:
        cur = c.spaces.get(sid)
        if cur is sp:
            if cur is not None and (len(cur.values) != len(vals) or cur.values != vals
                                    or len(cur.conditions) != len(conds) or cur.conditions != conds):
                return False
            continue
        if cur is None or sp is None or fam is not None or cur.family is not None:
            return False
        if (cur.operator != op or cur.args != args or cur.requires != reqs
                or cur.values != vals or cur.conditions != conds):
            return False
    return True


_SAME_MISSING = object()


def _dict_same_entries(a: Mapping, b: Mapping) -> bool:
    if a is b:
        return True
    if len(a) != len(b):
        return False
    if type(a) is dict and type(b) is dict:
        b_get = b.get
        missing = _SAME_MISSING
        for k, v in a.items():
            bv = b_get(k, missing)
            if bv is v:
                continue
            if bv is missing or bv != v:
                return False
        return True
    return a == b


def _theory_table(c: Content, induced: bool) -> tuple[Any, dict[str, int]]:
    """``(table, property index)``: the theorems of the content numbered for the Rust kernel
    (``_query.TheoryTable``), kept in ``c._combine_cache``; with ``induced``, the table also has
    the implications the characterisations induce (:func:`induced_clauses`)."""
    if len(STATUSES) != 3:
        raise AssertionError("the propagation kernel assumes three statuses")
    key = ("table", len(c.theorems), len(c.properties))
    entry = c._combine_cache.get(key)
    size_key = (len(c.theorems), len(c.properties), len(c.property_order))
    if entry is None and induced:
        ihit = _THEORY_TABLE_INDUCED_CACHE.get(size_key)
        if (ihit is not None and _dict_same_entries(c.theorems, ihit[0])
                and _dict_same_entries(c.properties, ihit[1])
                and c.property_order == ihit[2]
                and _dict_same_entries(c.axioms, ihit[8])
                and _dict_same_entries(c.operators, ihit[9])
                and _char_dep_matches(c, ihit[3])):
            ind_clauses, ind_table, prop_index, shared_groundings = ihit[4], ihit[5], ihit[6], ihit[7]
            if c._induced is None:
                c._induced = ind_clauses
            if c._induced is ind_clauses:
                c._combine_cache[key] = [ind_table, prop_index, ind_clauses]
                if shared_groundings is not None and "groundings" not in c._combine_cache:
                    c._combine_cache["groundings"] = dict(shared_groundings)
                return ind_table, prop_index
    if entry is None:
        hit = _THEORY_TABLE_BASE_CACHE.get(size_key)
        if (hit is not None and _dict_same_entries(c.theorems, hit[0])
                and _dict_same_entries(c.properties, hit[1])
                and c.property_order == hit[2] and hasattr(hit[3], "clone_base")):
            table = hit[3].clone_base()
            prop_index = hit[4]
        else:
            prop_index = {p: i for i, p in enumerate(c.properties)}
            index = prop_index.setdefault  # a theorem of an invalid content may name an unknown property

            def lits(clause: Iterable[Literal]) -> list[tuple[int, bool]]:
                return [(index(p, len(prop_index)), v) for p, v in clause]

            implications, transfers = [], []
            for t in c.theorems.values():
                if t.kind == "implication":
                    implications.append((t.id, list(t.axioms), STATUS_RANK.get(t.status, -1), list(t.conditions),
                                         lits(t.implication_clause())))
                elif t.kind == "transfer":
                    transfers.append((
                        t.id, t.operator, list(t.axioms), STATUS_RANK.get(t.status, -1), list(t.conditions),
                        [(bool(t.clause_conditions(cl)),
                          [(0 if role == "result" else int(role[3:]), index(p, len(prop_index)), v)
                           for role, p, v in cl])
                         for cl in t.clauses],
                    ))
            secondary = c.secondary_properties
            position = {p: i for i, p in enumerate(c.property_order)}
            table = _query.TheoryTable(
                list(prop_index), [p in secondary for p in prop_index],
                [position.get(p, len(position)) for p in prop_index], implications, transfers,
                [t.id for t in c.theorems.values() if t.kind == "characterisation"],
            )
            if len(c.theorems) >= 100 and hasattr(table, "clone_base"):
                if len(_THEORY_TABLE_BASE_CACHE) >= 8:
                    _THEORY_TABLE_BASE_CACHE.clear()
                _THEORY_TABLE_BASE_CACHE[size_key] = (
                    dict(c.theorems), dict(c.properties), tuple(c.property_order), table.clone_base(), prop_index
                )
        entry = c._combine_cache[key] = [table, prop_index, None]
    table, prop_index, has_induced = entry
    if induced:
        clauses = induced_clauses(c)  # (derives rows without the induced implications)
        if has_induced is not clauses:
            ihit = _THEORY_TABLE_INDUCED_CACHE.get(size_key)
            if (ihit is not None and _dict_same_entries(c.theorems, ihit[0])
                    and _dict_same_entries(c.properties, ihit[1])
                    and c.property_order == ihit[2]
                    and _dict_same_entries(c.axioms, ihit[8])
                    and _dict_same_entries(c.operators, ihit[9])
                    and ihit[4] is clauses
                    and _char_dep_matches(c, ihit[3])):
                table = ihit[5]
                entry[0] = table
                entry[2] = clauses
                if ihit[7] is not None:
                    c._combine_cache["groundings"] = dict(ihit[7])
                return table, prop_index
            index = prop_index.get
            table.set_induced([
                (x.theorem.id, list(x.theorem.axioms), STATUS_RANK.get(x.theorem.status, -1),
                 list(x.theorem.conditions), [(index(p), v) for p, v in x.theorem.implication_clause()],
                 list(x.spaces))
                for x in clauses
            ])
            entry[2] = clauses
            if (groundings := c._combine_cache.get("groundings")) is not None:
                groundings.clear()  # (they are of the table as it was)
            if len(c.theorems) >= 100:
                dep_ids = _char_dep_space_ids(c)
                snap = _char_dep_snapshot(c, dep_ids)
                if len(_THEORY_TABLE_INDUCED_CACHE) >= 8:
                    _THEORY_TABLE_INDUCED_CACHE.clear()
                g_dict = c._combine_cache.setdefault("groundings", {})
                _THEORY_TABLE_INDUCED_CACHE[size_key] = (
                    dict(c.theorems), dict(c.properties), tuple(c.property_order), snap, clauses, table, prop_index,
                    g_dict, dict(c.axioms), dict(c.operators),
                )
    return table, prop_index


def _combine_native(subject: str, facts: Mapping[tuple[str, str], Derivation], subj_of: Mapping[str, str],
                    grounding: Any, roles: tuple[str, ...], role_index: Mapping[str, int],
                    prop_index: Mapping[str, int], present: Any = None, arg_rows: list | None = None,
                    table: Any = None) -> Row:
    """The row :func:`_combine` derives, by the Rust kernel (same values, derivations and order).
    ``present`` says which of the grounding's conditional clauses apply (``TheoryTable.present``).
    ``arg_rows`` holds the arguments' rows, as (index of the role, derivations or the kernel's
    result for the row), where ``facts`` leaves them out. With ``table`` (the grounding's, which
    ``prop_index`` numbers the properties of), the row makes its derivations when they are
    first read (:class:`Row`)."""
    (fact_roles, fact_props, fact_vals, fact_status), derivations = _fact_lists(facts, role_index, prop_index)
    subjects = [subj_of[r] for r in roles]
    if table is not None and LAZY_ROWS:
        violations, result = grounding.row_result(
            subjects, fact_roles, fact_props, fact_vals, fact_status, STATUSES, Derivation,
            _DERIVATION_FIELDS, arg_rows, prop_index if arg_rows else None,
            STATUS_RANK if arg_rows else None, present)
        row = Row._of_native(subject, derivations, result, prop_index, table)
    else:
        row = Row(subject, derivations)
        # (the derived values are added to the row's derivations, after its facts)
        violations = grounding.row(subjects, fact_roles, fact_props, fact_vals,
                                   fact_status, derivations, Derivation, STATUSES, _DERIVATION_FIELDS,
                                   arg_rows, prop_index if arg_rows else None,
                                   STATUS_RANK if arg_rows else None, present)
    row.contradictions = _violation_messages(violations)
    return row


def _fact_lists(facts: Mapping[tuple[str, str], Derivation], role_index: Mapping[str, int],
                prop_index: Mapping[str, int]) -> tuple[tuple[list, list, list, list], dict[str, Derivation]]:
    """The facts of a row as the kernel takes them (the role and the property of each, its
    value and the rank of its status, for those it has numbers for), and those about the
    subject, by property."""
    fact_roles: list[int] = []
    fact_props: list[int] = []
    fact_vals: list[bool] = []
    fact_status: list[int] = []
    derivations: dict[str, Derivation] = {}
    rank = STATUS_RANK.get
    for (s, p), d in facts.items():
        ri = role_index.get(s)
        pi = prop_index.get(p)
        if ri is not None and pi is not None:
            fact_roles.append(ri)
            fact_props.append(pi)
            fact_vals.append(d.value)
            fact_status.append(rank(d.status, -1))
        if s == "_r":
            derivations[p] = d
    return (fact_roles, fact_props, fact_vals, fact_status), derivations


def _violation_messages(violations: Iterable) -> list[str]:
    """What a row says of the clauses the kernel found violated, each once."""
    problems: list[str] = []
    for tid, lits in violations:
        msg = f"{tid} is violated by " + ", ".join(f"{a}:{literal_str((b, not w))}" for a, b, w in lits)
        if msg not in problems:
            problems.append(msg)
    return problems


def space_requirements(c: Content, sid: str) -> tuple[str, ...]:
    """A construction needs its own axioms and those of every argument.

    These assumptions govern availability of the space, not global deduction.
    Traverse afresh so staged overlays and edited synthetic fixtures stay valid.
    """
    spaces = c.spaces
    space = spaces.get(sid)
    if space is None:
        return ()
    args = space.args
    if not args:
        return tuple(sorted(set(space.requires))) if space.requires else ()
    if not space.requires:
        # Fast path for the common case: shallow ZFC constructions with no requirements.
        simple = True
        for arg in args:
            below = spaces.get(arg)
            if below is not None and (below.args or below.requires):
                simple = False
                break
        if simple:
            return ()
    # (asked a hundred thousand times in a build: a loop, where a recursive local function
    # would leave a cycle for the collector at every call)
    requirements: set[str] = set()
    seen = {sid}
    todo = [space]
    while todo:
        space = todo.pop()
        if space.requires:
            requirements.update(space.requires)
        for arg in space.args:
            if arg not in seen:
                seen.add(arg)
                if (below := spaces.get(arg)) is not None:
                    todo.append(below)
    return tuple(sorted(requirements)) if requirements else ()


def space_row(c: Content, sid: str, axioms: Iterable[str] = (), _stack: tuple[str, ...] = (),
              induced: bool = True) -> Row:
    """The full derived row of a space under the axiom literals ``axioms`` (and what Lean-verified
    axiom implications derive from them): theorems whose axioms are among them apply, and an
    independent value takes the value of a case whose axioms are among them. In ZFC (no axioms)
    an independent value contributes nothing.

    With ``induced`` (the default) the clauses that characterisations induce apply too, except
    those of a characterisation that lists the space itself; ``induced=False`` gives the row from
    the content's own implications and transfer theorems only, from which the induced clauses are
    computed (so there is no circularity)."""
    cache = c._rows
    sp = c.spaces.get(sid)
    if not axioms and sp is not None and not sp.requires and not sp.args:
        key = (sid, (), induced)
        row = cache.get(key)
        if row is not None:
            return row
        axioms_t: tuple[str, ...] = ()
    else:
        raw_reqs = () if (sp is not None and not sp.requires and not sp.args) else space_requirements(c, sid)
        if not axioms and not raw_reqs:
            axioms_t = ()
        else:
            raw_tuple = (axioms if type(axioms) is tuple else tuple(axioms)) if not raw_reqs else (*axioms, *raw_reqs)
            acache = _axiom_cache(c)
            ctbl = acache["closure_of"]
            cached_t = ctbl.get(raw_tuple)
            if cached_t is None:
                cached_t = ctbl[raw_tuple] = tuple(sorted(axiom_closure(c, raw_tuple)))
            axioms_t = cached_t
        key = (sid, axioms_t, induced)
        row = cache.get(key)
        if row is not None:
            return row
    if sid in _stack:
        raise ValueError("construction cycle: " + " -> ".join(_stack + (sid,)))
    if any("~" + a in axioms_t for a in axioms_t if not a.startswith("~")):
        row = Row(sid, contradictions=["construction requirements contradict the supplied axioms"])
        cache[key] = row
        return row
    sp = c.spaces[sid]
    args = [space_row(c, a, axioms_t, _stack + (sid,), induced) for a in sp.args if a in c.spaces]
    row = _combine(sid, _asserted_facts(sp, axioms_t, c), args, sp.operator, c, axioms_t, induced)
    cache[key] = row
    return row


def witness_only(c: Content, sid: str, axioms: Iterable[str] = ()) -> set[str]:
    """For a member of a family: the properties whose value in its row is shown only for the witness,
    not for every parameter satisfying its hypothesis. A value is *general* if it is taken from the
    family, or follows by theorems (which hold of every space) from general values and from side
    conditions the family establishes; a value of the member's own value files, or one resting on one
    of them or on a side condition recorded for the member itself, is about the witness. Empty for a
    space that is not a member (its row is about that space)."""
    sp = c.spaces[sid]
    if sp.family is None or (not sp.values and not sp.conditions and sp.operator is None):
        return set()
    row = space_row(c, sid, axioms)
    # (asked of each member for the grid and again for its facts: kept with the row's identity,
    # as the derived cases are)
    cache = c.__dict__.setdefault('_derived_case_cache', {})
    cache_key = ("witness_only", sid, tuple(axioms))
    hit = cache.get(cache_key)
    if hit is not None and hit[0] is row:
        return set(hit[1])
    fam_conds = set(inherited_conditions(c, sid))
    memo: dict[str, bool] = {}
    derivs = row.derivations
    derivs_get = derivs.get
    theorems_get = c.theorems.get

    def general(p: str) -> bool:
        hit_g = memo.get(p)
        if hit_g is not None:
            return hit_g
        memo[p] = False  # no cycles in a derivation, but be safe
        d = derivs_get(p)
        if d is None:
            ok = False
        elif d.asserted:
            ok = d.family is not None
        else:
            t = theorems_get(d.theorem)
            if t is not None and t.conditions:
                ok = True
                for role, cid in t.conditions:
                    if role is None and cid not in fam_conds:
                        ok = False
                        break
            else:
                ok = True
            if ok:
                for s, q, _ in d.premises:
                    if s == sid and not general(q):
                        ok = False
                        break
        memo[p] = ok
        return ok

    only = {p for p in derivs if not general(p)}
    cache[cache_key] = (row, frozenset(only))
    return only


# ---------------------------------------------------------------------------
# Characterisations and the clauses they induce


@dataclass
class InducedClause:
    """A clause a characterisation induces: every space satisfying the characterisation's
    hypotheses (and conditions) is homeomorphic to one of its listed spaces, all of which have
    ``property`` with ``value``; since the property is invariant under homeomorphism (its
    ``lean_invariant``), every such space has it too. ``derivations`` are the listed spaces'
    derivations of the value, computed without any characterisation; ``status`` is the weakest of
    the characterisation's status and theirs. ``theorem`` is the clause as an implication whose id
    is the characterisation's (so a derivation cites the characterisation)."""

    characterisation: str
    property: str
    value: bool
    status: str
    derivations: tuple[tuple[str, Derivation], ...] | None
    theorem: Theorem
    _lazy_rows: tuple[tuple[str, Row], ...] | None = field(default=None, repr=False, compare=False)

    def __post_init__(self) -> None:
        if self.derivations is None and self._lazy_rows is not None:
            del self.__dict__["derivations"]

    def __getattr__(self, name: str):
        if name == "derivations":
            lazy = self._lazy_rows
            if lazy is not None:
                pid = self.property
                val = tuple((s, r.derivation(pid)) for s, r in lazy)
                self.__dict__["derivations"] = val
                self._lazy_rows = None
                return val
            return None
        raise AttributeError(f"{type(self).__name__!r} object has no attribute {name!r}")

    @property
    def spaces(self) -> tuple[str, ...]:
        tspaces = self.theorem.spaces
        lazy = self._lazy_rows
        if lazy is not None:
            if len(tspaces) == len(lazy):
                return tspaces if isinstance(tspaces, tuple) else tuple(tspaces)
            return tuple(s for s, _ in lazy)
        ds = self.derivations
        if len(tspaces) == len(ds):
            return tspaces if isinstance(tspaces, tuple) else tuple(tspaces)
        return tuple(s for s, _ in ds)


def characterisation_rows(c: Content, t: Theorem) -> list[Row]:
    """The rows of a characterisation's listed spaces, derived without characterisations."""
    return [space_row(c, s, induced=False) for s in t.spaces]


def induced_clauses(c: Content) -> list[InducedClause]:
    """Every clause the characterisations of the content induce, in content order: for each
    characterisation (whose listed spaces all exist) and each property with an invariance lemma
    that is not among its hypotheses, if every listed space has the same definite value of the
    property (derived without characterisations), the clause "hypotheses ⇒ that value"."""
    if c._induced is not None:
        return c._induced
    if len(c.theorems) >= 100:
        size_key = (len(c.theorems), len(c.properties), len(c.property_order))
        ihit = _THEORY_TABLE_INDUCED_CACHE.get(size_key)
        if (ihit is not None and _dict_same_entries(c.theorems, ihit[0])
                and _dict_same_entries(c.properties, ihit[1])
                and c.property_order == ihit[2]
                and _dict_same_entries(c.axioms, ihit[8])
                and _dict_same_entries(c.operators, ihit[9])
                and _char_dep_matches(c, ihit[3])):
            c._induced = ihit[4]
            return c._induced
    chars = [
        t for t in c.theorems.values()
        if t.kind == "characterisation" and t.status in STATUS_RANK and t.spaces
        and not any(s not in c.spaces or space_requirements(c, s) for s in t.spaces)
    ]
    if not chars:
        c._induced = []
        return c._induced
    inv_pids = [pid for pid, p in c.properties.items() if p.lean_invariant is not None and p.lean is not None]
    if not inv_pids:
        c._induced = []
        return c._induced
    unique_spaces = list(dict.fromkeys(s for t in chars for s in t.spaces))
    prefetch_space_rows(c, unique_spaces, induced=False)
    row_by_space: dict[str, Row | None] = {}
    known_by_space: dict[str, list[tuple[bool, str] | None]] = {}
    for s in unique_spaces:
        try:
            r = space_row(c, s, induced=False)
        except ValueError:
            row_by_space[s] = None
            continue
        row_by_space[s] = r
        known_by_space[s] = r.known_each(inv_pids)
    out: list[InducedClause] = []
    for t in chars:
        rows = [row_by_space.get(s) for s in t.spaces]
        if any(r is None for r in rows):
            continue
        krows = [known_by_space[s] for s in t.spaces]
        hyp = {p for p, _ in t.hypotheses}
        n_rows = len(rows)
        if n_rows == 1:
            r0, k0 = rows[0], krows[0]
            s0 = t.spaces[0]
            lazy_pair = ((s0, r0),)
            for idx, pid in enumerate(inv_pids):
                if pid in hyp:
                    continue
                kv = k0[idx]
                if kv is None:
                    continue
                value, st = kv
                status = weakest((t.status, st))
                th = Theorem(t.id, t.name, "implication", t.axioms, status, None, None, {}, (), "", t.path,
                             hypotheses=t.hypotheses, conclusion=(pid, value), conditions=t.conditions,
                             induced_by=t.id, spaces=t.spaces)
                out.append(InducedClause(t.id, pid, value, status, None, th, lazy_pair))
        else:
            k0 = krows[0]
            rest_k = krows[1:]
            lazy_pairs = tuple(zip(t.spaces, rows))
            for idx, pid in enumerate(inv_pids):
                if pid in hyp:
                    continue
                kv0 = k0[idx]
                if kv0 is None:
                    continue
                value = kv0[0]
                st_list = [t.status, kv0[1]]
                same = True
                for kr in rest_k:
                    kv = kr[idx]
                    if kv is None or kv[0] != value:
                        same = False
                        break
                    st_list.append(kv[1])
                if not same:
                    continue
                status = weakest(st_list)
                th = Theorem(t.id, t.name, "implication", t.axioms, status, None, None, {}, (), "", t.path,
                             hypotheses=t.hypotheses, conclusion=(pid, value), conditions=t.conditions,
                             induced_by=t.id, spaces=t.spaces)
                out.append(InducedClause(t.id, pid, value, status, None, th, lazy_pairs))
    c._induced = out
    return out


def induced_implications(c: Content, axioms: Iterable[str] = (), subject: str | None = None) -> list[Theorem]:
    """The induced clauses as implications (see :func:`induced_clauses`) whose axioms are among
    ``axioms``; for a ``subject`` (a space id), leaving out those of characterisations that list it
    (whose clauses rest on its own values)."""
    allowed = set(axioms)
    base = None if subject is None else _COPY_SUFFIX_RE.sub("", subject)
    if base is None:
        return [x.theorem for x in induced_clauses(c)
                if not x.theorem.axioms or allowed.issuperset(x.theorem.axioms)]
    return [x.theorem for x in induced_clauses(c)
            if (not x.theorem.axioms or allowed.issuperset(x.theorem.axioms)) and base not in x.theorem.spaces]


# ---------------------------------------------------------------------------
# Expressions

Expr = Any  # a space id (str) or (operator id, (Expr, ...))


def expr_str(e: Expr) -> str:
    if isinstance(e, str):
        return e
    op, args = e
    return f"{op}(" + ", ".join(expr_str(a) for a in args) + ")"


def expr_json(e: Expr) -> Any:
    if isinstance(e, str):
        return e
    return {"operator": e[0], "args": [expr_json(a) for a in e[1]]}


def expr_spaces(e: Expr) -> list[str]:
    if isinstance(e, str):
        return [e]
    return [s for a in e[1] for s in expr_spaces(a)]


@functools.lru_cache(maxsize=1 << 16)
def parse_expr(text: str) -> Expr:
    """Parse ``op(a, op(b, c))`` style expressions. (Kept by the text: a build parses the recipe
    of each example of a study several times, and an expression is not changed.)"""
    tokens = _EXPR_TOKEN_RE.findall(text)
    e, pos = _parse_expr(tokens, 0, text)
    if pos != len(tokens):
        raise ValueError(f"trailing input in expression {text!r}")
    return e


_EXPR_TOKEN_RE = re.compile(r"[a-z0-9-]+|[(),]")


def _parse_expr(tokens: list[str], pos: int, text: str) -> tuple[Expr, int]:
    """The expression that starts at ``tokens[pos]``, and where it ends."""
    if pos >= len(tokens):
        raise ValueError(f"unexpected end of expression {text!r}")
    name = tokens[pos]
    pos += 1
    if pos < len(tokens) and tokens[pos] == "(":
        arg, pos = _parse_expr(tokens, pos + 1, text)
        args = [arg]
        while tokens[pos] == ",":
            arg, pos = _parse_expr(tokens, pos + 1, text)
            args.append(arg)
        if tokens[pos] != ")":
            raise ValueError(f"expected ')' in {text!r}")
        return (name, tuple(args)), pos + 1
    return name, pos


def _expr_requirements(c: Content, e: Expr) -> set[str]:
    """The axioms the spaces of an expression require."""
    if isinstance(e, str):
        return set(space_requirements(c, e))
    out: set[str] = set()
    for arg in e[1]:
        out |= _expr_requirements(c, arg)
    return out


def evaluate(c: Content, e: Expr, axioms: Iterable[str] = ()) -> Row:
    """The row of an expression: leaves are space rows; operator nodes use the operator's transfer
    theorems and the implications. Properties the rules do not determine are absent (unknown).

    Constructed rows share the per-content cache with named spaces, using a tagged key
    distinct from named-space lookups. Clearing ``c._rows`` invalidates both kinds of row;
    a new or replaced Content starts with a fresh cache."""
    if isinstance(e, str):
        return space_row(c, e, axioms)
    key = _evaluation_key(c, e, axioms if type(axioms) is tuple else tuple(axioms), _row_memo(c))
    row = c._rows.get(key)
    if row is not None:
        return row
    subject, axioms, _ = key
    op, args = e
    rows = [evaluate(c, a, axioms) for a in args]
    if any(r.contradictions for r in rows):
        row = Row(subject, contradictions=[message for r in rows for message in r.contradictions])
        c._rows[key] = row
        return row
    # Give each argument occurrence its own subject, so that sum(x, x) has two arguments.
    renamed = [r._renamed(f"{r.subject}#{i}") if any(r.subject == o.subject for o in rows[: i - 1]) else r
               for i, r in enumerate(rows, start=1)]
    row = _combine(subject, {}, renamed, op, c, axioms)
    c._rows[key] = row
    return row


def _evaluation_key(c: Content, e: Expr, axioms: tuple[str, ...], memo: dict) -> tuple:
    """The key of the row of the expression ``e`` (not a space) under ``axioms`` among the
    content's rows: its text, the closure of the axioms with those its spaces require, and the
    mark of an expression's row. Kept in ``memo`` (:func:`_row_memo`), as what else the rows
    are derived with: each example of a study is asked for several times."""
    asked = ("evaluate", e, axioms)
    key = memo.get(asked)
    if key is None:
        info_key = ("expr_info", e)
        info = memo.get(info_key)
        if info is None:
            op, args = e
            parts: list[str] = []
            reqs: set[str] | None = None
            for a in args:
                if isinstance(a, str):
                    parts.append(a)
                    sr = space_requirements(c, a)
                    if sr:
                        if reqs is None:
                            reqs = set(sr)
                        else:
                            reqs.update(sr)
                else:
                    sub_key = ("expr_info", a)
                    sub = memo.get(sub_key)
                    if sub is None:
                        sub = (expr_str(a), frozenset(_expr_requirements(c, a)))
                        memo[sub_key] = sub
                    parts.append(sub[0])
                    if sub[1]:
                        if reqs is None:
                            reqs = set(sub[1])
                        else:
                            reqs.update(sub[1])
            info = memo[info_key] = (f"{op}({', '.join(parts)})", frozenset(reqs) if reqs else frozenset())
        estr, ereqs = info
        if not axioms and not ereqs:
            closed: tuple[str, ...] = ()
        elif not ereqs:
            closed = memo.get(("axioms", axioms))
            if closed is None:
                closed = memo[("axioms", axioms)] = tuple(sorted(axiom_closure(c, axioms)))
        else:
            all_ax = frozenset(axioms) | ereqs if axioms else ereqs
            ck = ("ax_close_fset", all_ax)
            closed = memo.get(ck)
            if closed is None:
                closed = memo[ck] = tuple(sorted(axiom_closure(c, all_ax)))
        key = memo[asked] = (estr, closed, "expression")
    return key


#: Whether :func:`prefetch_rows` derives rows together (``_query.derive_rows``); without it, it
#: does nothing, and :func:`evaluate` derives each row when it is asked.
BATCH_ROWS = hasattr(_query, "derive_rows")

#: whether a job of ``_query.derive_rows`` has a place for the facts a row is given
_ROW_JOB_FACTS = BATCH_ROWS and "facts" in (_query.derive_rows.__doc__ or "")

#: Whether the rows of the spaces are derived together too (:func:`prefetch_space_rows`), each
#: from its own values and the rows of its arguments; without it, :func:`space_row` derives
#: each when it is asked (the reference).
ROW_FACTS = _ROW_JOB_FACTS

#: how many threads derive the rows of a batch (None: one per CPU of the process, eight at most)
ROW_THREADS: int | None = None

#: the fewest rows that are derived on more than one thread
_THREADED_ROWS_MIN = 64


def _derive_deferred(jobs: Sequence[tuple], threads: int) -> list[Row | None]:
    """The rows of what :func:`_combine` deferred (``defer``), derived together by the Rust
    kernel, on several threads where there are many (``_query.derive_rows``): each as
    :func:`_combine` would have derived it; None for one that cannot be derived (:func:`_combine`
    says why, when it is asked without ``defer``)."""
    if not jobs:
        return []
    # (an extension that takes no facts is given none: _combine then defers no row with any)
    results = _query.derive_rows([job[1:6] if _ROW_JOB_FACTS else job[1:5] for job in jobs], len(STATUSES),
                                 threads if len(jobs) >= _THREADED_ROWS_MIN else 1)
    rows: list[Row | None] = []
    for job, result in zip(jobs, results):
        if result is None:
            rows.append(None)
            continue
        row = Row._of_native(job[0], job[8], result[1], job[6], job[7])
        row.contradictions = _violation_messages(result[0])
        rows.append(row)
    return rows


def prefetch_space_rows(c: Content, spaces: Iterable[str], *, induced: bool = True) -> None:
    """Derive together the rows :func:`space_row` would derive for these spaces (with no axioms
    but those each requires, and the induced clauses when ``induced`` is True), and keep them as it does:
    :func:`space_row` then finds them. The spaces that are built from no other are derived at
    once by the Rust kernel, on several threads, then those built from them, and so on; a row
    that cannot be derived so is left to :func:`space_row`."""
    if not (BATCH_ROWS and NATIVE_PROPAGATION and LAZY_ROWS and ROW_FACTS):
        return
    rows = c._rows
    known = c.spaces
    # Fast-skip spaces already derived under their zero-axiom key (the 99% case on repeat calls
    # such as build_profile_dag / CardinalTables / Site._compute).
    pending: list[str] = []
    for start in spaces:
        sp = known.get(start)
        if sp is None:
            continue
        if (start, (), induced) in rows and not sp.requires and not space_requirements(c, start):
            continue
        pending.append(start)
    if not pending:
        return
    # the spaces by depth: a space after those it is built from (one in a cycle, or built
    # from a space the content lacks a row for, is left out)
    depth: dict[str, int] = {}
    for start in pending:
        if start in depth or start not in known:
            continue
        stack = [(start, iter(known[start].args))]
        depth[start] = -1  # (being visited)
        while stack:
            sid, args = stack[-1]
            for a in args:
                if a in known and a not in depth:
                    depth[a] = -1
                    stack.append((a, iter(known[a].args)))
                    break
            else:
                stack.pop()
                below = [depth[a] for a in known[sid].args if a in known]
                depth[sid] = -2 if any(d < 0 for d in below) else 1 + max(below, default=-1)
    levels: list[list[str]] = []
    for sid, d in depth.items():
        if d >= 0:
            while len(levels) <= d:
                levels.append([])
            levels[d].append(sid)
    threads = ROW_THREADS or min(os.process_cpu_count() or 1, 8)
    for level in levels:
        jobs = []
        for sid in level:
            try:
                axioms = tuple(sorted(axiom_closure(c, space_requirements(c, sid))))
                key = (sid, axioms, induced)
                if key in rows or any("~" + a in axioms for a in axioms if not a.startswith("~")):
                    continue
                sp = known[sid]
                args = [space_row(c, a, axioms, induced=induced) for a in sp.args if a in known]
                out = _combine(sid, _asserted_facts(sp, axioms, c), args, sp.operator, c, axioms, induced, defer=True)
            except Exception:  # noqa: BLE001 (space_row raises it where it is asked for the row)
                continue
            if type(out) is tuple:
                jobs.append((key, out))
            else:
                rows[key] = out
        for (key, _), row in zip(jobs, _derive_deferred([job for _, job in jobs], threads)):
            if row is not None:
                rows[key] = row


def prefetch_rows(c: Content, expressions: Iterable[tuple[Expr, Iterable[str]]], *, threads: int | None = None) -> None:
    """Derive together the rows :func:`evaluate` would derive for these expressions, each with
    its axioms, and keep them as it does: :func:`evaluate` then finds them. The rows of the
    spaces are derived as usual; those of the operator nodes that depend on no other are derived
    at once by the Rust kernel, on several threads (``_query.derive_rows``). An expression whose
    row cannot be derived is left alone: :func:`evaluate` says what is wrong with it."""
    if not (BATCH_ROWS and NATIVE_PROPAGATION and LAZY_ROWS):
        return
    rows = c._rows
    memo = _row_memo(c)
    depth_of: dict[tuple, int] = {}
    order: list[tuple] = []  # the nodes to derive: (key, expression, axioms, keys of the arguments)
    levels: list[list[int]] = []  # per depth: the indices of its nodes in ``order``
    zfc_leaves: list[str] = []
    zfc_leaves_seen: set[str] = set()
    ax_leaves: dict[tuple[str, ...], list[str]] = {}
    ax_leaves_seen: set[tuple[str, tuple[str, ...]]] = set()
    known_spaces = c.spaces

    def visit(e: Expr, axioms: tuple[str, ...]) -> tuple[int, tuple | None]:
        if isinstance(e, str):
            if e in known_spaces:
                if not axioms:
                    if e not in zfc_leaves_seen:
                        zfc_leaves_seen.add(e)
                        if (e, (), True) not in rows:
                            zfc_leaves.append(e)
                else:
                    lk = (e, axioms)
                    if lk not in ax_leaves_seen:
                        ax_leaves_seen.add(lk)
                        if (e, axioms, True) not in rows:
                            ax_leaves.setdefault(axioms, []).append(e)
            return 0, None
        key = _evaluation_key(c, e, axioms, memo)
        axioms = key[1]
        depth = depth_of.get(key)
        if depth is None:
            if key in rows:
                depth = 0
            else:
                below = [visit(a, axioms) for a in e[1]]
                depth = 1 + max(d for d, _ in below)
                if depth > len(levels):
                    levels.append([])
                levels[depth - 1].append(len(order))
                order.append((key, e, axioms, [k for _, k in below]))
            depth_of[key] = depth
        return depth, key

    for e, axioms in expressions:
        try:
            visit(e, tuple(axioms))
        except Exception:  # noqa: BLE001 (evaluate raises it where it is asked for the row)
            continue
    if zfc_leaves:
        prefetch_space_rows(c, zfc_leaves)
    if threads is None:
        threads = ROW_THREADS or min(os.process_cpu_count() or 1, 8)
    if ax_leaves:
        single_ax: dict[str, list[str]] = {}
        multi_ax: list[tuple[tuple[str, ...], list[str]]] = []
        for ax, sids in ax_leaves.items():
            if len(ax) == 1:
                single_ax[ax[0]] = sids
            else:
                multi_ax.append((ax, sids))
        if single_ax:
            prefetch_axiom_rows(c, single_ax)
        for ax, sids in multi_ax:
            # Batch multi-axiom closed leaf closures level-by-level via _derive_deferred.
            ldepth: dict[str, int] = {}
            for start in sids:
                if start in ldepth or start not in known_spaces:
                    continue
                stack = [(start, iter(known_spaces[start].args))]
                ldepth[start] = -1
                while stack:
                    sid_, sargs = stack[-1]
                    for a in sargs:
                        if a in known_spaces and a not in ldepth:
                            ldepth[a] = -1
                            stack.append((a, iter(known_spaces[a].args)))
                            break
                    else:
                        stack.pop()
                        below = [ldepth[a] for a in known_spaces[sid_].args if a in known_spaces]
                        ldepth[sid_] = -2 if any(d < 0 for d in below) else 1 + max(below, default=-1)
            llevels: list[list[str]] = []
            for sid_, d in ldepth.items():
                if d >= 0:
                    while len(llevels) <= d:
                        llevels.append([])
                    llevels[d].append(sid_)
            for llevel in llevels:
                ljobs = []
                for sid_ in llevel:
                    try:
                        full_ax = tuple(sorted(axiom_closure(c, set(ax) | space_requirements(c, sid_))))
                        lkey = (sid_, full_ax, True)
                        if lkey in rows or any("~" + a in full_ax for a in full_ax if not a.startswith("~")):
                            continue
                        sp = known_spaces[sid_]
                        largs = [space_row(c, a, full_ax) for a in sp.args if a in known_spaces]
                        out = _combine(sid_, _asserted_facts(sp, full_ax, c), largs, sp.operator, c, full_ax, True, defer=True)
                    except Exception:  # noqa: BLE001
                        continue
                    if type(out) is tuple:
                        ljobs.append((lkey, out))
                    else:
                        rows[lkey] = out
                for (lkey, _), lrow in zip(ljobs, _derive_deferred([job for _, job in ljobs], threads)):
                    if lrow is not None:
                        rows[lkey] = lrow
    done: dict[tuple, Row] = {}
    for level in levels:
        jobs = []
        for i in level:
            key, e, axioms, arg_keys = order[i]
            try:
                args = []
                for a, k in zip(e[1], arg_keys):
                    row = space_row(c, a, axioms) if k is None else (done.get(k) or rows.get(k))
                    if row is None:
                        break
                    args.append(row)
                else:
                    # (what evaluate does with the rows of the arguments)
                    if any(r.contradictions for r in args):
                        done[key] = Row(key[0], contradictions=[m for r in args for m in r.contradictions])
                        continue
                    renamed = [r._renamed(f"{r.subject}#{n}") if any(r.subject == o.subject for o in args[: n - 1])
                               else r for n, r in enumerate(args, start=1)]
                    out = _combine(key[0], {}, renamed, e[0], c, axioms, defer=True)
                    if type(out) is tuple:
                        jobs.append((key, out))
                    else:
                        done[key] = out
            except Exception:  # noqa: BLE001
                continue
        for key, row in zip([key for key, _ in jobs], _derive_deferred([job for _, job in jobs], threads)):
            if row is not None:
                done[key] = row
    # (kept in the order evaluate keeps them: an expression after those it is built from)
    for key, *_ in order:
        row = done.get(key)
        if row is not None and key not in rows:
            rows[key] = row


# ---------------------------------------------------------------------------
# Validation


@dataclass
class References:
    """The source layers and crosswalks that cross-ids are checked against (each optional)."""

    book_properties: dict[str, set[str]] | None = None  # book layer -> property ids
    book_spaces: dict[str, set[int]] | None = None  # book layer -> example numbers
    bibliography: set[str] | None = None
    bibliography_kinds: dict[str, str] | None = None  # id -> kind (charts, pi-base, reference)
    pibase: Any = None  # PiBase
    pibase_crosswalk: Any = None  # crosswalk.Crosswalk
    mathlib_crosswalk: Any = None  # mathlib_crosswalk.MathlibCrosswalk


def load_references(*, book_sources: Mapping[str, Any] | None = None,
                    index: list[dict] | None = None) -> References:
    """The real source layers and crosswalks."""
    from .crosswalk import load_crosswalk
    from .mathlib_crosswalk import load_mathlib_crosswalk
    from .pibase import load_pibase
    from .sources import load_source

    books = dict(book_sources) if book_sources is not None else {b: load_source(SOURCES_DIR / b) for b in BOOKS}
    if index is None:
        index = safe_load_yaml((SOURCES_DIR / "index.yaml").read_text(encoding="utf-8")) or []
    return References(
        book_properties={b: {p.id for p in s.properties} for b, s in books.items()},
        book_spaces={b: {sp.number for sp in s.spaces} for b, s in books.items()},
        bibliography={e["id"] for e in index},
        bibliography_kinds={e["id"]: e.get("kind") for e in index},
        pibase=load_pibase(SOURCES_DIR / "pi-base"),
        pibase_crosswalk=load_crosswalk(),
        mathlib_crosswalk=load_mathlib_crosswalk(),
    )


def mathlib_declarations(mcw: Any) -> dict:
    """Declaration name -> Decl (kind, module) for every declaration the Mathlib crosswalk records."""
    from .mathlib_crosswalk import _all_decls

    return _all_decls(mcw)


def _axiom_refs(c: Content, refs: Iterable[str], where: str, problems: list[str]) -> None:
    for a in refs:
        aid = a[1:] if a.startswith("~") else a
        if aid not in c.axioms:
            problems.append(f"{where}: axiom {a!r} is not in content/axioms/")


#: the end of the problem :func:`lean_module_problems` reports for a module under ``Wip/`` (a staged
#: space's module until it is integrated: the staging check reports it as a step for the integrator)
WIP_MODULE_PROBLEM = "is in the holding directory Wip/, which the library does not build"


def lean_module_problems(where: str, module: object, lean_dir: Path | None = None) -> list[str]:
    """A ``lean.module`` of our own library (``TopologyByExample.…``) must name an existing file
    under ``lean/TopologyByExample/``, outside the holding directory ``Wip/`` (which ``lake build``
    does not build). Other modules (Mathlib's, a fixture's) are not checked here."""
    if not isinstance(module, str) or not module.startswith("TopologyByExample."):
        return []
    if lean_dir is None:
        from .mathlib_crosswalk import LEAN_DIR as lean_dir
    parts = module.split(".")
    if "Wip" in parts[1:]:
        return [f"{where}: Lean module {module} {WIP_MODULE_PROBLEM}"]
    path = lean_dir.joinpath(*parts).with_suffix(".lean")
    if not path.is_file():
        return [f"{where}: Lean module {module} not found (no file {'/'.join(parts)}.lean under lean/)"]
    return []


def _status_problems(where: str, status: str | None, lean: str | None, proof: str | None, problems: list[str]) -> None:
    if status not in STATUSES:
        problems.append(f"{where}: status {status!r} is not one of {', '.join(STATUSES)}")
        return
    if (status == "lean") != (lean is not None):
        problems.append(f"{where}: 'lean' must be given exactly when status is lean")
    if proof is not None and status != "lean":
        problems.append(f"{where}: 'lean_proof' only goes with status lean")


def _conjuncts(expr: str) -> list[str]:
    """The top-level conjuncts of a Lean proposition ``A ∧ B ∧ C`` (outside brackets)."""
    out, depth, cur = [], 0, ""
    i = 0
    while i < len(expr):
        ch = expr[i]
        if ch in "([{⟨":
            depth += 1
        elif ch in ")]}⟩":
            depth -= 1
        if depth == 0 and ch == "∧":
            out.append(cur.strip())
            cur = ""
        else:
            cur += ch
        i += 1
    out.append(cur.strip())
    return out


def book_expression_matches(c: Content, p: Property, expression: str | None) -> bool:
    """Is the Mathlib crosswalk's ``expression`` for the book's notion of ``p`` our property's Lean
    expression, or, for a property with ``book_bundles``, its conjunction with the bundled
    properties' (in any order; our expression may itself be a conjunction)?"""
    if expression is None or p.lean is None:
        return expression == p.lean
    if not p.book_bundles:
        return expression == p.lean
    want = _conjuncts(p.lean)
    for q in p.book_bundles:
        if q not in c.properties or c.properties[q].lean is None:
            return False
        want += _conjuncts(c.properties[q].lean)
    return sorted(_conjuncts(expression)) == sorted(want)


@_without_collection
def validate_content(c: Content, refs: References | None = None) -> list[str]:
    """Every problem with the content (empty when valid). Cross-ids are checked against ``refs``
    where given."""
    refs = refs or References()
    problems = list(c.problems)
    problems += space_group_problems(c)
    problems += highlight_problems(c)
    if len(c.spaces) >= 32:
        prefetch_space_rows(c, c.spaces)
    if (c.root / "cardinals.yaml").exists():
        from .cardinals import INPUTS, prefetch_profiles, premises, profile, read_computations

        for pid in sorted(INPUTS):
            if pid not in c.properties or not c.properties[pid].lean:
                problems.append(f"cardinals.yaml: missing Lean property {pid}")
        if not problems:
            try:
                direct = read_computations(c)
                contexts = [(premises(c, sid), items) for sid, items in direct.items()]
                prefetch_profiles(contexts)
                for facts, items in contexts:
                    profile(facts, items)
            except (ValueError, yaml.YAMLError) as exc:
                problems.append(f"cardinals.yaml: {exc}")
    root_prefix = str(c.root) + os.sep
    root_type = type(c.root)

    class _LazyRel:
        __slots__ = ("p",)

        def __init__(self, p: Path):
            self.p = p

        def __str__(self) -> str:
            text = str(self.p)
            if text.startswith(root_prefix) and type(self.p) is root_type:
                return text[len(root_prefix):]
            return str(_rel(self.p, c.root))

    rel = _LazyRel

    for kind, table in (("property", c.properties), ("operator", c.operators), ("axiom", c.axioms),
                        ("space", c.spaces), ("theorem", c.theorems), ("slice", c.slices),
                        ("problem", c.open_problems), ("family", c.families), ("glossary", c.glossary)):
        for i in table:
            if not ID_RE.match(i):
                problems.append(f"{kind} id {i!r} is not a kebab-case slug")
    all_ids: dict[str, str] = {}
    for kind, table in (("property", c.properties), ("space", c.spaces), ("theorem", c.theorems),
                        ("operator", c.operators), ("axiom", c.axioms), ("slice", c.slices),
                        ("problem", c.open_problems), ("family", c.families), ("glossary", c.glossary)):
        for i in table:
            if i in all_ids:
                problems.append(f"id {i!r} is used by both a {all_ids[i]} and a {kind}")
            all_ids.setdefault(i, kind)

    mdecls = mathlib_declarations(refs.mathlib_crosswalk) if refs.mathlib_crosswalk is not None else None

    # properties
    for pid, p in c.properties.items():
        where = rel(p.path)
        x = p.cross_ids
        book = x.get("steen-seebach")
        if book is not None and refs.book_properties is not None:
            if not any(book in ids for ids in refs.book_properties.values()):
                problems.append(f"{where}: steen-seebach property {book!r} is not in the book's properties.yaml")
        for q in p.book_bundles:
            if q == pid or q not in c.properties:
                problems.append(f"{where}: book_bundles names {q!r}, which is not another property")
        if p.book_bundles and book is None:
            problems.append(f"{where}: book_bundles says what the book's column bundles, but there is no book cross-id")
        pb = x.get("pi-base")
        lit = p.pibase_literal
        if pb is not None:
            if not isinstance(pb, str) or not PIBASE_P_RE.match(pb.removeprefix("~")):
                problems.append(f"{where}: pi-base id {pb!r} is not of the form P000000 (or ~P000000, negated)")
                lit = None
            elif refs.pibase is not None and lit[0] not in refs.pibase.properties:
                problems.append(f"{where}: pi-base property {lit[0]} is not in the snapshot")
            if lit is not None and book is not None and refs.pibase_crosswalk is not None:
                # the crosswalk records the book's notion: this property's literal and the bundled ones'
                want = {lit}
                for q in p.book_bundles:
                    ql = c.properties[q].pibase_literal if q in c.properties else None
                    if ql is None:
                        problems.append(f"{where}: the bundled property {q!r} has no pi-base cross-id")
                    else:
                        want.add(ql)
                m = refs.pibase_crosswalk.properties.get(book)
                shown = " ∧ ".join(("" if v else "~") + u for u, v in sorted(want))
                if m is None or len(m.pibase) != len(want) or set(m.pibase) != want:
                    problems.append(f"{where}: the book--pi-Base crosswalk does not map {book!r} to exactly {shown}")
        ml = x.get("mathlib")
        if ml is not None and mdecls is not None:
            if ml not in mdecls:
                problems.append(f"{where}: Mathlib declaration {ml!r} is not recorded in the Mathlib crosswalk")
            if book is not None:
                m = refs.mathlib_crosswalk.properties.get(book)
                if m is None or not book_expression_matches(c, p, m.expression):
                    want = " ∧ ".join([p.lean or "?"] + [c.properties[q].lean or "?" for q in p.book_bundles
                                                         if q in c.properties])
                    problems.append(f"{where}: lean {want!r} differs from the Mathlib crosswalk's expression "
                                    f"for {book!r} ({None if m is None else m.expression!r})")
        if p.lean is not None and not re.search(r"(?<![\w.'])X(?![\w'])", p.lean):
            problems.append(f"{where}: lean expression {p.lean!r} does not mention the space variable X")
        if p.lean_invariant is not None:
            if p.lean is None:
                problems.append(f"{where}: lean_invariant needs the property's lean expression")
            if not re.fullmatch(r"[\w.'₀-₉]+", p.lean_invariant):
                problems.append(f"{where}: lean_invariant {p.lean_invariant!r} is not a declaration name")

    # operators
    for oid, o in c.operators.items():
        if o.lean is not None:
            for i in range(1, o.arity + 1):
                if f"{{arg{i}}}" not in o.lean:
                    problems.append(f"{rel(o.path)}: lean template {o.lean!r} does not use {{arg{i}}}")
        if o.notation is not None:
            for i in range(1, o.arity + 1):
                if f"{{arg{i}}}" not in o.notation:
                    problems.append(f"{rel(o.path)}: notation {o.notation!r} does not use {{arg{i}}}")

    # side conditions: the literals that imply them must be properties with a Lean expression
    for cid, cond in c.conditions.items():
        for pid, _ in cond.implied_by:
            if pid not in c.properties:
                problems.append(f"{CONDITIONS_FILE}: {cid}: implied_by names unknown property {pid!r}")
            elif c.properties[pid].lean is None:
                problems.append(f"{CONDITIONS_FILE}: {cid}: implied_by names {pid!r}, which has no Lean expression")

    # theorems
    for tid, t in c.theorems.items():
        where = rel(t.path)
        _status_problems(where, t.status, t.lean, t.lean_proof, problems)
        _axiom_refs(c, t.axioms, where, problems)
        if t.lean is not None and t.lean != "instance" and t.lean_proof is None and not re.fullmatch(r"[\w.'₀-₉]+", t.lean):
            problems.append(f"{where}: lean {t.lean!r} is neither 'instance' nor a declaration name")
        for pid in sorted(t.properties()):
            if pid not in c.properties:
                problems.append(f"{where}: unknown property {pid!r}")
        for role, cid in t.conditions:
            if cid not in c.conditions:
                problems.append(f"{where}: condition {cid!r} is not in content/{CONDITIONS_FILE}")
            if t.kind == "transfer" and role != "result" and t.operator in c.operators \
                    and int(role[3:]) > c.operators[t.operator].arity:
                problems.append(f"{where}: condition on {role} exceeds the arity of {t.operator}")
        if t.kind == "general":
            if t.lean is not None and (t.lean == "instance" or t.lean_proof is not None
                                       or not re.fullmatch(r"[\w.'₀-₉]+", t.lean)):
                problems.append(f"{where}: a general theorem's lean names the declaration that proves it "
                                "(no 'instance', no lean_proof)")
            if "## Statement" not in t.body:
                problems.append(f"{where}: a general theorem states itself in a '## Statement' section")
            for key, table in (("operators", c.operators), ("spaces", c.spaces)):
                for x in t.concerns.get(key, ()):
                    if x not in table:
                        problems.append(f"{where}: concerns unknown {key[:-1]} {x!r}")
        elif t.kind == "implication":
            props = [p for p, _ in t.hypotheses]
            if len(set(props)) != len(props) or (t.conclusion is not None and t.conclusion[0] in props):
                problems.append(f"{where}: a property occurs twice")
        elif t.kind == "characterisation":
            problems += characterisation_problems(c, t, where)
        else:
            op = c.operators.get(t.operator)
            if op is None:
                problems.append(f"{where}: unknown operator {t.operator!r}")
            else:
                for cl in t.clauses:
                    for role, _, _ in cl:
                        if role != "result" and int(role[3:]) > op.arity:
                            problems.append(f"{where}: {role} exceeds the arity {op.arity} of {op.id}")
                if t.stated is not None:
                    if op.exchange is None:
                        problems.append(f"{where}: 'exchange' needs {op.id} to be the same for either order of its "
                                        "arguments (its 'exchange')")
                    if any(role == "result" for role, _ in t.stated_conditions):
                        problems.append(f"{where}: 'exchange' cannot be used with a condition on the result")
                    for pid in sorted({p for cl in t.clauses for role, p, _ in cl if role == "result"}):
                        if pid in c.properties and c.properties[pid].lean_invariant is None:
                            problems.append(f"{where}: 'exchange' needs {pid} to have a 'lean_invariant'")
        x = t.cross_ids
        pbs = x.get("pi-base") or []
        if not isinstance(pbs, list) or not all(isinstance(i, str) and PIBASE_T_RE.match(i) for i in pbs):
            problems.append(f"{where}: cross_ids.pi-base must be a list of T000000 ids")
        elif refs.pibase is not None:
            for i in pbs:
                if i not in refs.pibase.theorems:
                    problems.append(f"{where}: pi-base theorem {i} is not in the snapshot")
        ml = x.get("mathlib")
        if ml is not None and mdecls is not None and ml not in mdecls:
            problems.append(f"{where}: Mathlib declaration {ml!r} is not recorded in the Mathlib crosswalk")
        _source_refs(t.sources, where, refs, problems)

    # spaces
    pibase_owner: dict[str, str] = {}  # π-Base space -> the space whose row covers it
    for sid, sp in c.spaces.items():
        where = rel(sp.path)
        _axiom_refs(c, sp.requires, where, problems)
        if sp.lean:
            problems += lean_module_problems(where, sp.lean.get("module"))
        for cid, sc in sp.conditions.items():
            if cid not in c.conditions:
                problems.append(f"{where}: condition {cid!r} is not in content/{CONDITIONS_FILE}")
            _status_problems(f"{where} (condition {cid})", sc.status, sc.lean, sc.lean_proof, problems)
            if sc.status == "lean" and sp.lean is None:
                problems.append(f"{where}: condition {cid} has status lean, but the space has no lean type")
        if sp.operator is not None:
            op = c.operators.get(sp.operator)
            if op is None:
                problems.append(f"{where}: unknown operator {sp.operator!r}")
            elif len(sp.args) != op.arity:
                problems.append(f"{where}: {op.id} takes {op.arity} argument(s), got {len(sp.args)}")
            for a in sp.args:
                if a not in c.spaces:
                    problems.append(f"{where}: unknown argument space {a!r}")
                elif c.spaces[a].subject is None and c.spaces[a].example_name is None:
                    # (a member is named as an argument by its example_name, which then suffices)
                    problems.append(f"{where}: argument space {a!r} needs forms.subject (its name as the subject "
                                    "of a sentence, e.g. \"the Sorgenfrey line\")")
        x = sp.cross_ids
        nums = x.get("steen-seebach")
        if nums is not None:
            if not isinstance(nums, list) or not all(isinstance(n, int) and not isinstance(n, bool) for n in nums):
                problems.append(f"{where}: cross_ids.steen-seebach must be a list of example numbers")
                nums = []
            elif refs.book_spaces is not None:
                for n in nums:
                    if not any(n in s for s in refs.book_spaces.values()):
                        problems.append(f"{where}: no book example #{n}")
        pb = x.get("pi-base")
        if pb is not None:
            ids = [pb] if isinstance(pb, str) else pb
            if not isinstance(ids, list) or not ids or not all(isinstance(i, str) and PIBASE_S_RE.match(i) for i in ids):
                problems.append(f"{where}: cross_ids.pi-base must be a π-Base space id S000000 or a non-empty list "
                                f"of them, not {pb!r}")
                ids = []
            if len(set(ids)) != len(ids):
                problems.append(f"{where}: cross_ids.pi-base repeats an id")
            for i in ids:
                if refs.pibase is not None and i not in refs.pibase.spaces:
                    problems.append(f"{where}: pi-base space {i} is not in the snapshot")
                elif i in pibase_owner and pibase_owner[i] != sid:
                    problems.append(f"{where}: pi-base space {i} is already covered by the space {pibase_owner[i]} "
                                    "(a π-Base space is covered by one row)")
                pibase_owner.setdefault(i, sid)
            if refs.pibase_crosswalk is not None:
                # each π-Base id must be one of the crosswalk's counterparts of the book examples listed
                mapped = [refs.pibase_crosswalk.spaces.get(n) for n in nums or []]
                allowed = {s for m in mapped if m is not None for s in m.pibase}
                if allowed:
                    for i in ids:
                        if i not in allowed:
                            problems.append(f"{where}: the book--pi-Base crosswalk maps "
                                            f"{', '.join(f'#{n}' for n in nums or [])} to {', '.join(sorted(allowed))}, "
                                            f"not {i}")
        for pid, v in sp.values.items():
            vw = rel(v.path)
            if pid not in c.properties:
                problems.append(f"{vw}: unknown property {pid!r}")
            if v.value == "unknown":
                if v.status is not None or v.lean is not None or v.lean_proof is not None:
                    problems.append(f"{vw}: an unknown value has no status, lean or lean_proof")
                if v.problem is not None:
                    pr = c.open_problems.get(v.problem)
                    if pr is None:
                        problems.append(f"{vw}: unknown problem {v.problem!r}")
                    elif pr.status != "open":
                        problems.append(f"{vw}: problem {v.problem} is {pr.status}, so the cell is settled: record "
                                        "its value")
                    elif (sid, pid) not in pr.cells:
                        problems.append(f"{vw}: problem {v.problem} does not list this cell under 'cells'")
                continue
            if v.value == "independent":
                for k, cs in enumerate(v.cases, start=1):
                    cw = f"{vw}: case {k}"
                    _status_problems(cw, cs.status, cs.lean, cs.lean_proof, problems)
                    if cs.status == "lean" and sp.lean is None:
                        problems.append(f"{cw}: status lean, but the space has no lean type")
                    if not cs.axioms:
                        problems.append(f"{cw}: a case assumes at least one axiom literal (a value in ZFC "
                                        "is not independent)")
                    _axiom_refs(c, cs.axioms, cw, problems)
                    if cs.lean is not None and (cs.lean == "instance" or not re.fullmatch(r"[\w.'₀-₉]+", cs.lean)):
                        problems.append(f"{cw}: a case's lean names the declaration that proves it (no 'instance')")
                    if cs.status == "lean":
                        for a in cs.axioms:
                            ax = c.axioms.get(a.lstrip("~"))
                            if ax is not None and ax.lean is None:
                                problems.append(f"{cw}: status lean, but the axiom {a.lstrip('~')!r} has no Lean "
                                                "statement")
                if len({cs.value for cs in v.cases}) < 2:
                    problems.append(f"{vw}: an independent value needs cases with both values")
                for i, a in enumerate(v.cases):
                    for b in v.cases[i + 1:]:
                        if a.value != b.value and not _contradictory(c, a.axioms + b.axioms):
                            problems.append(f"{vw}: the cases {', '.join(a.axioms)} and {', '.join(b.axioms)} give "
                                            "different values but their axioms are not contradictory (through "
                                            "Lean-verified axiom implications)")
            else:
                _status_problems(vw, v.status, v.lean, v.lean_proof, problems)
                if v.status == "lean" and sp.lean is None:
                    problems.append(f"{vw}: status lean, but the space has no lean type")
            if v.status == "claimed" and not v.sources:
                problems.append(f"{vw}: a claimed value must cite its sources")
            _source_refs(v.sources, vw, refs, problems)
        for r in sp.results.values():
            rw = rel(r.path)
            if not ID_RE.match(r.id):
                problems.append(f"{rw}: result id {r.id!r} is not a kebab-case slug")
            _status_problems(rw, r.status, r.lean, None, problems)
            if r.lean is not None and (r.lean == "instance" or not re.fullmatch(r"[\w.'₀-₉]+", r.lean)):
                problems.append(f"{rw}: a result's lean names the declaration that proves it (no 'instance')")
            if r.status == "lean" and sp.lean is None:
                problems.append(f"{rw}: status lean, but the space has no lean type")
            if r.status == "claimed" and not r.sources:
                problems.append(f"{rw}: a claimed result must cite its sources")
            if "## Statement" not in r.body:
                problems.append(f"{rw}: a result states itself in a '## Statement' section")
            _axiom_refs(c, r.axioms, rw, problems)
            if r.axioms and not consistency_covered(c, r.axioms):
                problems.append(f"{rw}: the axioms {', '.join(r.axioms)} are not known to be jointly consistent "
                                f"(record it in content/{CONSISTENCY_FILE})")
            _source_refs(r.sources, rw, refs, problems)

    problems += family_problems(c, refs)

    # derivations: no contradictions, no cycles; redundant assertions
    for sid in c.spaces:
        try:
            row = space_row(c, sid)
        except ValueError as exc:
            problems.append(f"spaces/{sid}: {exc}")
            continue
        for msg in row.contradictions:
            problems.append(f"spaces/{sid}: asserted values contradict the theorems: {msg}")
        for pid, v in c.spaces[sid].values.items():
            if v.value == "unknown":
                d = row.derivation(pid)
                if d is not None:
                    problems.append(f"spaces/{sid}/{pid}.md: recorded as unknown, but {d.theorem} derives it")
            elif v.value == "independent":
                d = row.derivation(pid)
                if d is not None:
                    problems.append(f"spaces/{sid}/{pid}.md: independent, but {d.theorem} derives it in ZFC")
                for k, cs in enumerate(v.cases, start=1):
                    if not cs.axioms or _contradictory(c, cs.axioms):
                        continue
                    try:
                        crow = space_row(c, sid, cs.axioms)
                    except ValueError:
                        continue
                    for msg in crow.contradictions:
                        problems.append(f"spaces/{sid}/{pid}.md: case {k} ({', '.join(cs.axioms)}) contradicts the "
                                        f"theorems: {msg}")

    # slices
    sparse_digest = sparse_laws = None  # input_digest(c) and its projection laws, for every sparse study
    for slid, s in c.slices.items():
        where = rel(s.path)
        for pid in s.ambient:
            if pid not in c.properties:
                problems.append(f"{where}: unknown ambient property {pid!r}")
        if len(set(s.ambient)) != len(s.ambient):
            problems.append(f"{where}: repeated ambient property")
        overlap = set(s.ambient) & set(s.properties)
        if overlap:
            problems.append(f"{where}: ambient property also listed in properties: {', '.join(sorted(overlap))}")
        for pid in s.properties:
            if pid not in c.properties:
                problems.append(f"{where}: unknown property {pid!r}")
            elif not c.properties[pid].counted:
                problems.append(f"{where}: {pid!r} is not a counted property, so a slice cannot list it")
            elif not c.properties[pid].main and not s.ambient:
                problems.append(f"{where}: {pid!r} is a secondary property; a slice lists only main properties")
        if len(set(s.properties)) != len(s.properties):
            problems.append(f"{where}: repeated property")
        seen_chains: set[tuple[str, ...]] = set()
        for ch in s.chains:
            label = "--".join(ch)
            if ch in seen_chains:
                problems.append(f"{where}: chain {label} is listed twice")
            seen_chains.add(ch)
            try:
                lits = chain_resolvent(c, ch)
            except ValueError as exc:
                problems.append(f"{where}: chain {label}: {exc}")
                continue
            outside = sorted({p for p, _ in lits} - set(s.properties))
            if outside:
                problems.append(f"{where}: chain {label}: its resolvent mentions {', '.join(outside)}, which are not "
                                "properties of the slice")
            axioms = sorted({a for tid in ch for a in c.theorems[tid].axioms})
            if s.sparse is not None and not axioms:
                problems.append(f"{where}: sparse chains must be conditional, ZFC implications are already projected")
            if axioms and not consistency_covered(c, axioms):
                problems.append(f"{where}: chain {label}: the axioms {', '.join(axioms)} are not known to be jointly "
                                f"consistent (record it in content/{CONSISTENCY_FILE})")
        if s.sparse is not None:
            from .sparse_studies import input_digest, laws_of, prefetch_projections, proof_problems
            if sparse_digest is None:
                sparse_digest = input_digest(c)
                try:
                    sparse_laws = laws_of(c, sparse_digest)
                except (ValueError, IndexError, KeyError, TypeError):
                    sparse_laws = None  # each study then reports what is wrong with them
                if sparse_laws is not None:
                    prefetch_projections(c, [sl for sl in c.slices.values() if sl.sparse is not None], sparse_laws)
            problems += [f"{where}: {p}" for p in proof_problems(c, s, digest=sparse_digest, laws=sparse_laws)]
            for entry in s.sparse.conditional_recipes:
                _axiom_refs(c, entry.axioms, where, problems)
                if not consistency_covered(c, entry.axioms):
                    problems.append(f"{where}: conditional recipe axioms have no recorded joint consistency")
                for a in entry.axioms:
                    ax = c.axioms.get(a.lstrip("~"))
                    if ax is not None and ax.lean is None:
                        problems.append(f"{where}: conditional recipe axiom {a!r} has no Lean statement")
            continue
        for b in s.base_spaces + (s.top_space,):
            if b not in c.spaces:
                problems.append(f"{where}: unknown space {b!r}")
        if s.top_space not in s.base_spaces:
            problems.append(f"{where}: top_space must be one of base_spaces")
        for b in s.conditional_spaces:
            if b not in c.spaces:
                problems.append(f"{where}: unknown conditional space {b!r}")
            elif b in s.base_spaces:
                problems.append(f"{where}: conditional space {b!r} is also a base space")
        if len(set(s.conditional_spaces)) != len(s.conditional_spaces):
            problems.append(f"{where}: repeated conditional space")
        if s.combine not in c.operators:
            problems.append(f"{where}: the slice algorithm needs the operator {s.combine!r}")
        elif c.operators[s.combine].arity != 2:
            problems.append(f"{where}: the operator {s.combine!r} that combines the witnesses must be binary")
        if s.combine == "product":
            # the product transfer theorems need nonempty factors; the check_slice of a product
            # study requires every basic example to be nonempty
            if NONEMPTY not in c.conditions:
                problems.append(f"{where}: a product study needs the side condition {NONEMPTY!r} "
                                f"(content/{CONDITIONS_FILE})")
            if s.conditional or s.conditional_spaces:
                problems.append(f"{where}: a product study with open combinations (and so 'conditional' or "
                                "'conditional_spaces') is not supported")
        idx_props = set(s.properties)
        for k, cr in enumerate(s.conditional, start=1):
            for cl in cr.except_combinations:
                bad = sorted({p for p, _ in cl} - idx_props)
                if bad:
                    problems.append(f"{where}: conditional result {k}: 'except' combination "
                                    f"{', '.join(literal_str(x) for x in cl)} mentions {', '.join(bad)}, which are "
                                    "not properties of the slice")
                if len({p for p, _ in cl}) != len(cl):
                    problems.append(f"{where}: conditional result {k}: an 'except' combination repeats a property")
        if s.conditional and s.lean is None:
            problems.append(f"{where}: 'conditional' results are checked with the slice's Lean module: give 'lean' too")
        seen_cond: set[tuple[str, ...]] = set()
        for k, cr in enumerate(s.conditional, start=1):
            cw = f"{where}: conditional result {k}"
            _axiom_refs(c, cr.axioms, cw, problems)
            if cr.axioms in seen_cond:
                problems.append(f"{cw}: the axioms {', '.join(cr.axioms)} are listed twice")
            seen_cond.add(cr.axioms)
            for a in cr.axioms:
                ax = c.axioms.get(a.lstrip("~"))
                if ax is not None and ax.lean is None:
                    problems.append(f"{cw}: the axiom {a.lstrip('~')!r} has no Lean statement")
            if not consistency_covered(c, cr.axioms):
                problems.append(f"{cw}: the axioms {', '.join(cr.axioms)} are not known to be jointly consistent "
                                f"(record it in content/{CONSISTENCY_FILE})")
        if s.lean is not None:
            from .content_lean import slice_lean_name, slice_module_path
            from .mathlib_crosswalk import LEAN_DIR

            if not slice_module_path(s).is_file():
                problems.append(f"{where}: 'lean' is given, but there is no Lean module "
                                f"TopologyByExample.Slices.{slice_lean_name(s)} to check the slice data against")
            mod = LEAN_DIR.joinpath(*s.lean["module"].split(".")).with_suffix(".lean")
            if not mod.is_file():
                problems.append(f"{where}: Lean module {s.lean['module']} not found ({mod.relative_to(REPO_ROOT)})")

    # axioms: a Lean statement, and literature for the consistency of the axiom (and of its
    # negation wherever the negation is used)
    used_negated = axiom_negations_used(c)
    for aid, a in c.axioms.items():
        where = rel(a.path)
        if a.lean is None:
            problems.append(f"{where}: an axiom states itself in Lean ('lean': a proposition)")
        if a.negation is not None and (not a.negation.strip() or "\n" in a.negation):
            problems.append(f"{where}: 'negation' is a short wording of the negation on one line")
        notes = [(r, (r.note or "").strip().lower()) for r in a.references]
        lit = lambda r: refs.bibliography_kinds is None or refs.bibliography_kinds.get(r.source) == "reference"  # noqa: E731
        if not any(n.startswith(CONSISTENCY_NOTE) and not n.startswith(NEGATION_CONSISTENCY_NOTE) and lit(r)
                   for r, n in notes):
            problems.append(f"{where}: cite the consistency of the axiom: a reference to a bibliography entry of "
                            f"kind reference with a note starting {CONSISTENCY_NOTE!r}")
        if aid in used_negated and not any(n.startswith(NEGATION_CONSISTENCY_NOTE) and lit(r) for r, n in notes):
            problems.append(f"{where}: ~{aid} is used, so cite the consistency of the negation: a reference with a "
                            f"note starting {NEGATION_CONSISTENCY_NOTE!r}")

    # joint consistency: every result assuming several axiom literals is covered
    for rec in c.consistency:
        _axiom_refs(c, rec.axioms, CONSISTENCY_FILE, problems)
        if not rec.references:
            problems.append(f"{CONSISTENCY_FILE}: {', '.join(rec.axioms)}: cite the joint consistency in 'references'")
        for r in rec.references:
            _reference_problems(r, CONSISTENCY_FILE, refs, problems)
    for tid, t in c.theorems.items():
        if t.axiom_implication is not None:
            _axiom_refs(c, t.axiom_implication, rel(t.path), problems)
        if t.axioms and not consistency_covered(c, t.axioms):
            problems.append(f"{rel(t.path)}: the axioms {', '.join(t.axioms)} are not known to be jointly consistent "
                            f"(record it in content/{CONSISTENCY_FILE})")
    for sid, sp in c.spaces.items():
        requirements = space_requirements(c, sid)
        if requirements and not consistency_covered(c, requirements):
            problems.append(f"{rel(sp.path)}: the axioms {', '.join(requirements)} are not known to be jointly "
                            f"consistent (record it in content/{CONSISTENCY_FILE})")
        for pid, v in sp.values.items():
            for cs in v.cases:
                if not consistency_covered(c, (*requirements, *cs.axioms)):
                    problems.append(f"{rel(v.path)}: the case axioms {', '.join(cs.axioms) or '(none)'} are not known "
                                    f"to be jointly consistent")

    # open problems
    for pid, pr in c.open_problems.items():
        where = rel(pr.path)
        _axiom_refs(c, pr.axioms, where, problems)
        for x in pr.studies:
            if x not in c.slices:
                problems.append(f"{where}: unknown study (slice) {x!r}")
        for x in list(pr.properties) + [q for cl in pr.combinations for q, _ in cl]:
            if x not in c.properties:
                problems.append(f"{where}: unknown property {x!r}")
        if (pr.status == "open") != (pr.settled_by is None):
            problems.append(f"{where}: 'settled_by' is given exactly when the status is solved-here or solved-elsewhere")
        if pr.origin == "literature" and not pr.references:
            problems.append(f"{where}: a problem from the literature cites it in 'references'")
        for n in pr.notes:
            if not n.startswith("notes/") or not (REPO_ROOT / n).exists():
                problems.append(f"{where}: note {n!r} is not a path under notes/ that exists")
        if "## Statement" not in pr.body:
            problems.append(f"{where}: a problem states itself in a '## Statement' section")
        for sid, prop in pr.cells:
            sp = c.spaces.get(sid)
            if sp is None:
                problems.append(f"{where}: cell of unknown space {sid!r}")
                continue
            if prop not in c.properties:
                problems.append(f"{where}: cell of unknown property {prop!r}")
                continue
            v = sp.values.get(prop)
            if pr.status == "open":
                if v is None or v.value != "unknown" or v.problem != pid:
                    problems.append(f"{where}: the cell ({sid}, {prop}) is asked here, so spaces/{sid}/{prop}.md "
                                    f"must be value: unknown with problem: {pid}")
            elif v is not None and v.value == "unknown":
                problems.append(f"{where}: the problem is {pr.status}, but the cell ({sid}, {prop}) is still "
                                "recorded as unknown")
        decls = [x.declaration for x in pr.lean]
        if len(set(decls)) != len(decls):
            problems.append(f"{where}: a declaration is listed twice under 'lean'")
        for x in pr.lean:
            if "\n" in x.statement:
                problems.append(f"{where}: the statement of {x.declaration} is one sentence on one line")

    # glossary concepts
    for gid, g in c.glossary.items():
        where = rel(g.path)
        for topic in g.topics:
            if topic not in GLOSSARY_TOPIC_IDS:
                problems.append(f"{where}: unknown glossary topic {topic!r} "
                                f"(expected one of {', '.join(sorted(GLOSSARY_TOPIC_IDS))})")
        if not g.summary.strip():
            problems.append(f"{where}: glossary 'summary' must be non-empty")
        if "\n" in g.summary.strip():
            problems.append(f"{where}: glossary 'summary' must be a single line")
        if not g.body.strip():
            problems.append(f"{where}: glossary entry must have a non-empty body")

    # the front page's featured items: each links to a page of the content, once
    if c.home is not None:
        seen: set[str] = set()
        for f in c.home.featured:
            if not FEATURED_LINK_RE.match(f.link) or not (c.root / f.link).is_file():
                problems.append(f"{HOME_FILE}: featured link {f.link!r} is not a page of the content (a record, a "
                                "value of a space or a result about a space, relative to content/)")
            if f.link in seen:
                problems.append(f"{HOME_FILE}: featured link {f.link!r} is listed twice")
            seen.add(f.link)

    # references
    for record in iter_records(c):
        where = rel(record.path)
        for r in record.references:
            _reference_problems(r, where, refs, problems)
    return problems


def family_problems(c: Content, refs: References | None = None) -> list[str]:
    """What is wrong with the families and their members: the families' conditions, values and
    results; each member's family, hypothesis, witness and values (no value of its own that its
    family already gives, no two family values giving the same property)."""
    refs = refs or References()
    out: list[str] = []
    rel = lambda p: str(p.relative_to(c.root))  # noqa: E731
    for fid, f in c.families.items():
        where = rel(f.path)
        params = family_parameters(f)
        if f.lean is not None:
            out += lean_module_problems(where, f.lean.get("module"))
        if f.lean is not None and not params:
            out.append(f"{where}: lean.binders names no explicit parameter ((name : Type ...))")
        for cid, fc in f.conditions.items():
            for x in fc.implies:
                if x not in f.conditions:
                    out.append(f"{where}: condition {cid} implies unknown condition {x!r}")
                if x == cid:
                    out.append(f"{where}: condition {cid} implies itself")
            if fc.implies_proof is not None and not fc.implies:
                out.append(f"{where}: condition {cid} has implies_proof but implies nothing")
            if fc.property is not None and fc.property[0] not in c.properties:
                # or a side condition (conditions.yaml), which is only ever asserted, so positive
                if fc.property[0] not in c.conditions:
                    out.append(f"{where}: condition {cid} names unknown property {fc.property[0]!r}")
                elif not fc.property[1]:
                    out.append(f"{where}: condition {cid}: a side condition ({fc.property[0]}) is named positively")
        if not c.members(fid):
            out.append(f"{where}: the family has no member (a space with family: {fid})")
        orders = [c.spaces[m].order for m in c.members(fid) if c.spaces[m].order is not None]
        if len(set(orders)) != len(orders):
            out.append(f"{where}: two members of the family have the same 'order'")
        for vid, v in f.values.items():
            vw = rel(v.path)
            if not ID_RE.match(vid):
                out.append(f"{vw}: value id {vid!r} is not a kebab-case slug")
            if v.property is not None and v.property not in c.properties:
                out.append(f"{vw}: unknown property {v.property!r}")
            if v.condition is not None and v.condition not in c.conditions:
                out.append(f"{vw}: condition {v.condition!r} is not in content/{CONDITIONS_FILE}")
            for x in v.when:
                if x not in f.conditions:
                    out.append(f"{vw}: unknown condition {x!r} of the family")
            _status_problems(vw, v.status, v.lean, v.lean_proof, out)
            if v.status == "lean" and f.lean is None:
                out.append(f"{vw}: status lean, but the family has no Lean form")
            if v.status == "claimed" and not v.sources:
                out.append(f"{vw}: a claimed value must cite its sources")
            _source_refs(v.sources, vw, refs, out)
        for r in f.results.values():
            rw = rel(r.path)
            if not ID_RE.match(r.id):
                out.append(f"{rw}: result id {r.id!r} is not a kebab-case slug")
            _status_problems(rw, r.status, r.lean, None, out)
            if r.lean is not None and (r.lean == "instance" or not re.fullmatch(r"[\w.'₀-₉]+", r.lean)):
                out.append(f"{rw}: a result's lean names the declaration that proves it (no 'instance')")
            if r.status == "lean" and f.lean is None:
                out.append(f"{rw}: status lean, but the family has no Lean form")
            if r.status == "claimed" and not r.sources:
                out.append(f"{rw}: a claimed result must cite its sources")
            if "## Statement" not in r.body:
                out.append(f"{rw}: a result states itself in a '## Statement' section")
            for x in r.when:
                if x not in f.conditions:
                    out.append(f"{rw}: unknown condition {x!r} of the family")
            _axiom_refs(c, r.axioms, rw, out)
            _source_refs(r.sources, rw, refs, out)
    for sid, sp in c.spaces.items():
        if sp.family is None:
            continue
        where = rel(sp.path)
        f = c.families.get(sp.family)
        if f is None:
            out.append(f"{where}: unknown family {sp.family!r}")
            continue
        if sp.operator is not None:
            out.append(f"{where}: a member of a family is a base space (construction: base)")
        if sp.example is None:
            out.append(f"{where}: a member names its example ('example': the witness in words, e.g. "
                       "\"the natural numbers $\\mathbb{N}$\")")
        for x in sp.hypothesis:
            if x not in f.conditions:
                out.append(f"{where}: hypothesis names unknown condition {x!r} of {f.id}")
        if len(set(sp.hypothesis)) != len(sp.hypothesis):
            out.append(f"{where}: the hypothesis repeats a condition")
        for x in sp.witness_proofs:
            if x not in sp.hypothesis:
                out.append(f"{where}: witness_proofs names {x!r}, which is not in the hypothesis")
        params = family_parameters(f)
        if f.lean is not None and set(sp.witness) != set(params):
            out.append(f"{where}: the witness must give exactly the family's parameters ({', '.join(params)})")
        if f.lean is None and (sp.witness or sp.witness_proofs):
            out.append(f"{where}: the family has no Lean form, so the member has no Lean witness")
        given: dict[str, list[str]] = {}
        for fv in applicable_family_values(c, sid):
            given.setdefault(fv.subject, []).append(fv.key)
        for subj, keys in given.items():
            if len(keys) > 1:
                out.append(f"{where}: several family values apply to {subj}: {', '.join(keys)} (make their "
                           "conditions exclusive)")
        for pid in sp.values:
            if pid in given:
                out.append(f"{rel(sp.values[pid].path)}: the family already gives this value ({given[pid][0]}); "
                           "remove the file")
        for cid in sp.conditions:
            if cid in given:
                out.append(f"{where}: condition {cid} is already established by the family ({given[cid][0]})")
    return out


def characterisation_problems(c: Content, t: Theorem, where: str) -> list[str]:
    """What is wrong with a characterisation: its declaration, its listed spaces (which exist, are
    distinct, have Lean types when it is Lean-verified), its hypotheses, and its **sharpness**: every
    listed space satisfies the hypotheses and conditions (from its row derived without
    characterisations), and no two listed spaces have the same row on every recorded property and
    the same established side conditions (a cheap guard against listing a space twice, not a proof that they are not homeomorphic)."""
    out = []
    if t.lean is not None and (t.lean == "instance" or t.lean_proof is not None
                               or not re.fullmatch(r"[\w.'₀-₉]+", t.lean)):
        out.append(f"{where}: a characterisation's lean names the declaration that proves it "
                   "(no 'instance', no lean_proof)")
    props = [p for p, _ in t.hypotheses]
    if len(set(props)) != len(props):
        out.append(f"{where}: a property occurs twice")
    if len(set(t.spaces)) != len(t.spaces):
        out.append(f"{where}: a space is listed twice")
    missing = [s for s in t.spaces if s not in c.spaces]
    for s in missing:
        out.append(f"{where}: unknown space {s!r}")
    if missing or any(p not in c.properties for p in props):
        return out
    conditional = [sid for sid in t.spaces if space_requirements(c, sid)]
    if conditional:
        out.append(f"{where}: characterisations with conditional-existence witnesses are not supported: "
                   + ", ".join(conditional))
        return out
    for s in t.spaces:
        if t.status == "lean" and c.spaces[s].lean is None:
            out.append(f"{where}: status lean, but the listed space {s} has no Lean type")
    try:
        rows = characterisation_rows(c, t)
    except ValueError:
        return out
    for s, row in zip(t.spaces, rows):
        for p, v in t.hypotheses:
            if row.get(p) != v:
                out.append(f"{where}: the listed space {s} does not satisfy the hypothesis {literal_str((p, v))} "
                           f"(its value is {'not determined' if row.get(p) is None else row.get(p)}), so the list "
                           "is not sharp")
        for _, cid in t.conditions:
            if cid not in established_conditions(c, s):
                out.append(f"{where}: the listed space {s} does not have the condition {cid} established, so the "
                           "list is not sharp")
    for i, (a, ra) in enumerate(zip(t.spaces, rows)):
        for b, rb in zip(t.spaces[i + 1:], rows[i + 1:]):
            if ra.values == rb.values and set(established_conditions(c, a)) == set(established_conditions(c, b)):
                out.append(f"{where}: the listed spaces {a} and {b} have the same values on every property and the "
                           "same established side conditions; list each space once")
    return out


def _negate(lit: str) -> str:
    return lit[1:] if lit.startswith("~") else "~" + lit


def _axiom_cache(c: Content) -> dict:
    """Per-content cache for axiom-implication closures, consistency, and conditional theorems.

    Automatically invalidates if ``c.theorems``, ``c.axioms``, ``c.consistency``, or ``c._rows``
    changes (including ``c._rows.clear()`` or in-place replacement of axioms/consistency records).
    """
    rows = c.__dict__.get("_rows")
    row_tok = next(iter(rows.values()), None) if rows else None
    cache = c.__dict__.get("_axiom_cache")
    if cache is not None:
        # (asked hundreds of thousands of times in a build. CPython's dict/list equality checks
        # element identity first in C with zero allocations.)
        n_theorems, n_axioms, n_spaces, token, axioms_snap, consistency_snap = cache["key"]
        if (n_theorems == len(c.theorems) and n_axioms == len(c.axioms) and n_spaces == len(c.spaces)
                and token is row_tok and consistency_snap == c.consistency and axioms_snap == c.axioms):
            return cache
    key = (len(c.theorems), len(c.axioms), len(c.spaces), row_tok, dict(c.axioms), list(c.consistency))
    impl = [t.axiom_implication for t in c.theorems.values()
            if t.kind == "general" and t.axiom_implication is not None and t.status == "lean"]
    thm_axiom_sets = [frozenset(t.axioms) for t in c.theorems.values()
                      if t.axioms and t.kind in ("implication", "transfer", "characterisation")]
    thm_aids = frozenset(a.lstrip("~") for t in c.theorems.values() for a in t.axioms)
    ind_spaces: dict[str, tuple[frozenset[str], ...]] = {}
    for sid, sp in c.spaces.items():
        if sp.values:
            ind_ax = tuple(
                frozenset(cs.axioms)
                for v in sp.values.values()
                if v.value == "independent"
                for cs in v.cases
                if cs.axioms
            )
            if ind_ax:
                ind_spaces[sid] = ind_ax
    cache = {
        "key": key,
        "impl": impl,
        "consequences": {},
        "closure_of": {},
        "consistent_reaches": None,
        "consistency_results": {},
        "thm_axiom_sets": thm_axiom_sets,
        "thm_aids": thm_aids,
        "valid_pair": {},
        "branch_has_thm": {},
        "space_info": {},
        "space_tree_ax": {},
        "plain_viable": None,
        "space_reqs": {},
        "branch_theorems": {},
        "branch_compiled": {},
        "branch_transfers": {},
        "ind_spaces": ind_spaces,
    }
    c.__dict__["_axiom_cache"] = cache
    return cache


def axiom_closure(c: Content, literals: Iterable[str]) -> set[str]:
    """The literals and everything Lean-verified axiom implications derive from each of them."""
    lits = tuple(literals)
    if not lits:
        return set()
    if len(lits) == 1:
        return set(axiom_consequences(c, lits[0]))
    out: set[str] = set()
    for x in lits:
        out.update(axiom_consequences(c, x))
    return out


def _contradictory(c: Content, literals: Iterable[str]) -> bool:
    """Do the literals, closed under Lean-verified axiom implications, contain a literal and its
    negation?"""
    reach = axiom_closure(c, literals)
    return any(_negate(x) in reach for x in reach)


def literal_consistency_cited(c: Content, lit: str) -> bool:
    """Does the axiom record cite the consistency of this single literal (the axiom, or its
    negation)?"""
    a = c.axioms.get(lit.lstrip("~"))
    if a is None:
        return False
    want = NEGATION_CONSISTENCY_NOTE if lit.startswith("~") else CONSISTENCY_NOTE
    for r in a.references:
        n = (r.note or "").strip().lower()
        if n.startswith(want) and (lit.startswith("~") or not n.startswith(NEGATION_CONSISTENCY_NOTE)):
            return True
    return False


def axiom_consequences(c: Content, lit: str) -> set[str]:
    """``lit`` and every literal that Lean-verified axiom implications (general theorems with
    ``axiom_implication``) derive from it, using each implication and its contrapositive."""
    cache = _axiom_cache(c)
    hit = cache["consequences"].get(lit)
    if hit is not None:
        return set(hit)
    impl = cache["impl"]
    out, todo = {lit}, [lit]
    while todo:
        x = todo.pop()
        for h, k in impl:
            for a, b in ((h, k), (_negate(k), _negate(h))):
                if a == x and b not in out:
                    out.add(b)
                    todo.append(b)
    frozen = frozenset(out)
    cache["consequences"][lit] = frozen
    return set(frozen)


def consistency_covered(c: Content, literals: Iterable[str]) -> bool:
    """Is the set of axiom literals known to be jointly consistent with ZFC (relative to ZFC)?
    Yes if it is empty; if it is one literal whose consistency the axiom record cites; if it is
    contained in a recorded jointly consistent set; or if a single literal with cited consistency
    (or a recorded set) implies each of its literals through Lean-verified axiom implications. No
    completeness is aimed at: records are added only as results need them."""
    lits = frozenset(literals)
    if not lits:
        return True
    cache = _axiom_cache(c)
    results = cache["consistency_results"]
    hit = results.get(lits)
    if hit is not None:
        return hit
    if len(lits) == 1 and literal_consistency_cited(c, next(iter(lits))):
        results[lits] = True
        return True
    reaches = cache["consistent_reaches"]
    if reaches is None:
        bases: list[set[str]] = [set(r.axioms) for r in c.consistency]
        bases += [{x} for a in c.axioms for x in (a, "~" + a) if literal_consistency_cited(c, x)]
        reaches = [frozenset().union(*(axiom_consequences(c, x) for x in base)) for base in bases]
        cache["consistent_reaches"] = reaches
    ok = any(lits <= reach and not any(_negate(x) in reach for x in lits) for reach in reaches)
    results[lits] = ok
    return ok


def axiom_negations_used(c: Content) -> set[str]:
    """The axioms whose negation some theorem, space, value case or problem uses."""
    lits = [a for t in c.theorems.values() for a in t.axioms]
    lits += [a for sp in c.spaces.values() for a in sp.requires]
    lits += [a for sp in c.spaces.values() for v in sp.values.values() for cs in v.cases for a in cs.axioms]
    lits += [a for pr in c.open_problems.values() for a in pr.axioms]
    lits += [a for sp in c.spaces.values() for r in sp.results.values() for a in r.axioms]
    lits += [a for f in c.families.values() for r in f.results.values() for a in r.axioms]
    lits += [a for s in c.slices.values() for cr in s.conditional for a in cr.axioms]
    lits += [a for s in c.slices.values() if s.sparse is not None for cr in s.sparse.conditional_recipes for a in cr.axioms]
    return {a[1:] for a in lits if a.startswith("~")}


def axiom_uses(c: Content, aid: str) -> dict[str, list]:
    """What depends on the axiom ``aid`` or its negation: theorems, spaces, values (as
    (space, property)), results about spaces (as (space, result id)) and problems."""
    def mentions(lits) -> bool:
        return any(a.lstrip("~") == aid for a in lits)

    return {
        "theorems": sorted(t.id for t in c.theorems.values() if mentions(t.axioms)),
        "spaces": sorted(s for s in c.spaces if mentions(space_requirements(c, s))),
        "values": sorted((s, p) for s, sp in c.spaces.items() for p, v in sp.values.items()
                         if any(mentions(cs.axioms) for cs in v.cases)),
        "results": sorted((s, r) for s, sp in c.spaces.items() for r, x in sp.results.items() if mentions(x.axioms)),
        "problems": sorted(p for p, pr in c.open_problems.items() if mentions(pr.axioms)),
        "slices": sorted(x for x, s in c.slices.items() if any(mentions(cr.axioms) for cr in (*s.conditional, *(s.sparse.conditional_recipes if s.sparse is not None else ())))),
    }


def iter_records(c: Content) -> Iterable[Any]:
    """Every record of the content: properties, operators, axioms, theorems, slices, open problems,
    glossary entries, spaces (their value files and results) and families (their values and results);
    each has ``body``, ``path`` and ``references``."""
    for table in (c.properties, c.operators, c.axioms, c.theorems, c.slices, c.open_problems, c.glossary):
        yield from table.values()
    for sp in c.spaces.values():
        yield sp
        yield from sp.values.values()
        yield from sp.results.values()
    for f in c.families.values():
        yield f
        yield from f.values.values()
        yield from f.results.values()


def _reference_problems(r: Reference, where: str, refs: References, problems: list[str]) -> None:
    if refs.bibliography is not None and r.source not in refs.bibliography:
        problems.append(f"{where}: reference source {r.source!r} is not in data/sources/index.yaml")
    if not isinstance(r.locator, str) or not r.locator.strip():
        problems.append(f"{where}: reference to {r.source!r} needs a non-empty locator (e.g. 'Example 48', 'p. 22')")
    if r.note is not None and (not isinstance(r.note, str) or not r.note.strip()):
        problems.append(f"{where}: a reference's note must be a non-empty string when given")


def _source_refs(sources: Iterable[dict], where: str, refs: References, problems: list[str]) -> None:
    for s in sources:
        if refs.bibliography is not None and s["source"] not in refs.bibliography:
            problems.append(f"{where}: source {s['source']!r} is not in data/sources/index.yaml")


# ---------------------------------------------------------------------------
# The grid: every space x every property


@dataclass(frozen=True)
class DerivedCase:
    """A derived value under one literal of an exhaustive, consistent axiom split."""

    axioms: tuple[str, ...]
    value: bool
    status: str
    derivation: Derivation


def _branch_adds_nothing(c: Content, sid: str, lit: str, ac: dict | None = None) -> bool:
    """Is it plain that the row of ``sid`` under the axiom literal ``lit`` decides exactly what its
    row in ZFC decides? A sufficient test, made without deriving the row under ``lit``, for a
    space with no requirements: the same holds of its arguments, none of its independent values
    has a case under ``lit``, and none of the theorems that need an axiom ``lit`` gives (those
    the row under ``lit`` has over the ZFC row) is violated or one literal short of concluding
    on the ZFC values. The ZFC values are then closed under every theorem of the row under
    ``lit``, so the two rows have the same values (their derivations may differ). Every clause of
    such a theorem is tested, whether or not its side conditions are established, and anything
    unusual answers False: the caller then derives the row."""
    base = c._rows.get((sid, (), True))
    if base is None:
        base = space_row(c, sid)
    if ac is None:
        ac = _axiom_cache(c)
    known = ac.setdefault("adds_nothing", {})
    hit = known.get((sid, lit))
    if hit is not None and hit[0] is base:
        return hit[1]
    known[(sid, lit)] = (base, False)  # (a construction cycle answers False)
    answer = _plain_branch(c, sid, lit, base, ac)
    known[(sid, lit)] = (base, answer)
    return answer


def _plain_branch(c: Content, sid: str, lit: str, base: Row, ac: dict) -> bool:
    sp = c.spaces[sid]
    if base.contradictions:
        return False
    reqs_cache = ac["space_reqs"]
    reqs = reqs_cache.get(sid)
    if reqs is None:
        reqs = reqs_cache[sid] = space_requirements(c, sid)
    if reqs:
        return False
    sp_args = sp.args
    if sp_args:
        c_spaces = c.spaces
        for a in sp_args:
            if a not in c_spaces or a == sid:
                return False
    branch_thms = ac["branch_theorems"]
    extra = branch_thms.get(lit)
    if extra is None:
        allowed = axiom_consequences(c, lit)
        implications = [(t.implication_clause(), ()) for t in c.implications(allowed) if t.axioms]
        implications += [(x.theorem.implication_clause(), x.spaces) for x in induced_clauses(c)
                         if x.theorem.axioms and set(x.theorem.axioms) <= allowed]
        transfers: dict[str, list[Theorem]] = {}
        for t in c.theorems.values():
            if t.kind == "transfer" and t.axioms and set(t.axioms) <= allowed:
                transfers.setdefault(t.operator, []).append(t)
        extra = branch_thms[lit] = (allowed, implications, transfers)
    allowed, implications, transfers = extra
    ind_ax = ac["ind_spaces"].get(sid)
    if ind_ax is not None and any(ax <= allowed for ax in ind_ax):
        return False
    if sp_args and not all(_branch_adds_nothing(c, a, lit, ac) for a in sp_args):
        return False
    plain = sid if "#" not in sid else _COPY_SUFFIX_RE.sub("", sid)
    base_native = base.__dict__.get("_native")
    if base_native is not None and implications:
        _, base_res, prop_index, _ = base_native
        branch_compiled = ac["branch_compiled"]
        idx_key = (lit, id(prop_index))
        compiled = branch_compiled.get(idx_key)
        if compiled is None:
            all_idx: list[list[tuple[int, bool]]] = []
            scoped: list[tuple[list[tuple[int, bool]], tuple[str, ...]]] = []
            ok = True
            for clause, spaces in implications:
                cl_idx = []
                for p, v in clause:
                    pi = prop_index.get(p)
                    if pi is None:
                        ok = False
                        break
                    cl_idx.append((pi, v))
                if not ok:
                    break
                if not spaces:
                    all_idx.append(cl_idx)
                else:
                    scoped.append((cl_idx, spaces))
            if ok:
                qc_cls = getattr(_query, "QuietClauses", None)
                all_compiled = qc_cls(all_idx) if (qc_cls is not None and all_idx) else all_idx
                if qc_cls is not None and scoped:
                    by_spaces: dict[tuple[str, ...], list[list[tuple[int, bool]]]] = {}
                    scoped_space_set: set[str] = set()
                    all_plus_scoped_list = list(all_idx)
                    for cl_idx, spaces in scoped:
                        by_spaces.setdefault(spaces, []).append(cl_idx)
                        scoped_space_set.update(spaces)
                        all_plus_scoped_list.append(cl_idx)
                    scoped_compiled: Any = [(qc_cls(cls), spaces) for spaces, cls in by_spaces.items()]
                    all_plus_scoped = qc_cls(all_plus_scoped_list)
                    scoped_space_fset: frozenset[str] = frozenset(scoped_space_set)
                else:
                    scoped_compiled = scoped
                    all_plus_scoped = all_compiled
                    scoped_space_fset = frozenset()
                compiled = (all_compiled, scoped_compiled, qc_cls is not None, all_plus_scoped, scoped_space_fset)
            else:
                compiled = False
            branch_compiled[idx_key] = compiled
        if compiled is not False:
            all_compiled, scoped_compiled, is_native_qc, all_plus_scoped, scoped_space_fset = compiled
            if is_native_qc and plain not in scoped_space_fset:
                if all_plus_scoped and not base_res.clauses_quiet_compiled(all_plus_scoped):
                    return False
            else:
                if all_compiled:
                    quiet = (
                        base_res.clauses_quiet_compiled(all_compiled)
                        if is_native_qc
                        else base_res.clauses_quiet(all_compiled)
                    )
                    if not quiet:
                        return False
                if scoped_compiled:
                    if is_native_qc:
                        for qc_sc, spaces in scoped_compiled:
                            if plain not in spaces and not base_res.clauses_quiet_compiled(qc_sc):
                                return False
                    else:
                        active = [cl for cl, spaces in scoped_compiled if plain not in spaces]
                        if active and not base_res.clauses_quiet(active):
                            return False
        else:
            base_known = base.known
            for clause, spaces in implications:
                if plain not in spaces:
                    open_count = 0
                    sat = False
                    for p, v in clause:
                        k = base_known(p)
                        if k is None:
                            open_count += 1
                            if open_count >= 2:
                                sat = True
                                break
                        elif k[0] == v:
                            sat = True
                            break
                    if not sat:
                        return False
    else:
        base_known = base.known
        for clause, spaces in implications:
            if plain not in spaces:
                open_count = 0
                sat = False
                for p, v in clause:
                    k = base_known(p)
                    if k is None:
                        open_count += 1
                        if open_count >= 2:
                            sat = True
                            break
                    elif k[0] == v:
                        sat = True
                        break
                if not sat:
                    return False
    if sp.operator is not None:
        op_transfers = transfers.get(sp.operator)
        if op_transfers:
            arg_rows_list: list[tuple[str, Row]] = []
            c_rows = c._rows
            for a in sp_args:
                arow = c_rows.get((a, (), True))
                if arow is None:
                    arow = space_row(c, a)
                arg_rows_list.append((a, arow))
            qtc_cls = getattr(_query, "QuietTransferClauses", None)
            if base_native is not None and qtc_cls is not None:
                prop_index = base_native[2]
                native_rows = [base_native[1]]
                all_same_idx = True
                for _, arow in arg_rows_list:
                    an = arow.__dict__.get("_native")
                    if an is not None and an[2] is prop_index:
                        native_rows.append(an[1])
                    else:
                        all_same_idx = False
                        break
                if all_same_idx:
                    t_cache = ac["branch_transfers"]
                    t_key = (lit, sp.operator, id(prop_index))
                    compiled_tc = t_cache.get(t_key)
                    if compiled_tc is None:
                        tc_clauses: list[list[tuple[int, int, bool]]] = []
                        ok_tc = True
                        for t in op_transfers:
                            for cl in t.clauses:
                                cl_idx: list[tuple[int, int, bool]] = []
                                for role, p, v in cl:
                                    pi = prop_index.get(p)
                                    if pi is None:
                                        ok_tc = False
                                        break
                                    if role == "result":
                                        r_idx = 0
                                    elif role.startswith("arg") and role[3:].isdigit():
                                        r_idx = int(role[3:])
                                        if r_idx < 1 or r_idx > 254:
                                            r_idx = 255
                                    else:
                                        r_idx = 255
                                    cl_idx.append((r_idx, pi, v))
                                if not ok_tc:
                                    break
                                tc_clauses.append(cl_idx)
                            if not ok_tc:
                                break
                        compiled_tc = qtc_cls(tc_clauses) if ok_tc else False
                        t_cache[t_key] = compiled_tc
                    if compiled_tc is not False:
                        if not compiled_tc:
                            return True
                        subj_map: dict[str, int] = {sid: 0}
                        subj_ids = [0]
                        for a, _ in arg_rows_list:
                            aid_int = subj_map.get(a)
                            if aid_int is None:
                                aid_int = len(subj_map)
                                subj_map[a] = aid_int
                            subj_ids.append(aid_int)
                        return compiled_tc.is_quiet(native_rows, subj_ids)
            rows = {"result": (sid, base)}
            for i, (a, arow) in enumerate(arg_rows_list, start=1):
                rows[f"arg{i}"] = (a, arow)

            def quiet(clause: Iterable[tuple[str, str, bool]]) -> bool:
                """Is some literal of the clause true, or are two of them undecided? (Two roles may be
                the same space: the literals are counted by space.)"""
                open_literals = set()
                for role, p, v in clause:
                    entry = rows.get(role)
                    if entry is None:
                        return False
                    subject, r = entry
                    k = r.known(p)
                    if k is None:
                        open_literals.add((subject, p, v))
                    elif k[0] == v:
                        return True
                return len(open_literals) >= 2

            for t in op_transfers:
                if not all(quiet(cl) for cl in t.clauses):
                    return False
    return True


def derived_cases(c: Content, sid: str, pid: str) -> tuple[DerivedCase, ...]:
    """Find opposite derived values under a consistent axiom and its negation.

    Only existing proofs are used. No value records are synthesized, and no assertion of
    independence is made without cited relative consistency of both complementary cases.
    Candidates come from conditional premises in the construction tree and conditional
    theorems. The ordinary row and branch rows are cached by ``space_row``; results are
    cached with the ordinary row's identity so clearing the row cache also invalidates them.
    """
    row = space_row(c, sid)
    if row.known(pid) is not None or pid in c.spaces[sid].values:
        return ()
    if NATIVE_GRID:
        return _space_cases(c, sid, row).get(pid, ())
    return _row_cases(c, sid, pid, row, {})


def _reconstructible(c: Content, space: str, prop: str, axioms: tuple[str, ...], minimum: int,
                     seen: set | frozenset | None = None, memo: dict | None = None,
                     closed_ax: tuple[str, ...] | None = None) -> bool:
    """Is the value of ``prop`` in the row of ``space`` under ``axioms`` derived, at status rank
    ``minimum`` at least, by implications and transfer theorems from recorded values?"""
    c_spaces = c.spaces
    rows_cache = c._rows
    theorems_get = c.theorems.get
    ranks = STATUS_RANK
    active_seen: set[tuple[str, str]] = set(seen) if seen else set()

    def _rec(sp_id: str, pid: str) -> bool:
        key = (sp_id, pid)
        if key in active_seen or sp_id not in c_spaces:
            return False
        branch = rows_cache.get((sp_id, closed_ax, True)) if closed_ax is not None else None
        if branch is None:
            branch = space_row(c, sp_id, axioms)
        if memo is not None:
            mkey = (sp_id, pid, axioms, minimum)
            hit = memo.get(mkey)
            if hit is not None and hit[0] is branch:
                return hit[1]
        if branch.contradictions:
            ok = False
        else:
            k = branch.known(pid)
            if k is None or ranks[k[1]] < minimum:
                ok = False
            else:
                d = branch.derivation(pid)
                if d is None or ranks[d.status] < minimum:
                    ok = False
                elif d.asserted:
                    ok = True
                else:
                    theorem = theorems_get(d.theorem)
                    if theorem is None or theorem.kind not in ("implication", "transfer"):
                        ok = False
                    else:
                        active_seen.add(key)
                        ok = True
                        try:
                            for subj, p, value in d.premises:
                                sub_row = rows_cache.get((subj, closed_ax, True)) if closed_ax is not None else None
                                if sub_row is None:
                                    sub_row = space_row(c, subj, axioms)
                                sk = sub_row.known(p)
                                if sk is None or sk[0] != value or not _rec(subj, p):
                                    ok = False
                                    break
                        finally:
                            active_seen.remove(key)
        if memo is not None and (ok or not active_seen):
            memo[(sp_id, pid, axioms, minimum)] = (branch, ok)
        return ok

    return _rec(space, prop)


def _row_cases(c: Content, sid: str, pid: str, row: Row, state: dict) -> tuple[DerivedCase, ...]:
    """:func:`derived_cases` of a property that ``row``, the row of ``sid`` in ZFC, gives no
    value, the space recording none. ``state`` is the caller's, empty at first and passed again
    for the other properties of the same space while the content is not changed: it holds what
    is the same for all of them."""
    key = (sid, pid)
    cache = state.get("cache")
    if cache is None:
        cache = state["cache"] = c.__dict__.setdefault('_derived_case_cache', {})
    hit = cache.get(key)
    if hit is not None and hit[0] is row:
        return hit[1]
    sp_info = state.get("info")
    if sp_info is None:
        sp_info = state["info"] = _case_axioms(c, sid, row)
    viable_aids, branch_rows = sp_info[1], sp_info[2]
    if not viable_aids:
        cache[key] = (row, ())
        return ()

    answer = ()
    for aid in viable_aids:
        literals = (aid, '~' + aid)
        branches = _branches(c, sid, aid, branch_rows)
        if branches is None:
            continue
        # (the values first: most branches agree, and their derivations need not be made)
        known = [branch.known(pid) for branch in branches]
        if known[0] is None or known[1] is None or known[0][0] == known[1][0]:
            continue
        ds = [branch.derivation(pid) for branch in branches]
        if not all(_reconstructible(c, sid, pid, (a,), STATUS_RANK[d.status])
                   for a, d in zip(literals, ds)):
            continue
        pair = tuple(DerivedCase((a,), d.value, d.status, d) for a, d in zip(literals, ds))
        if all(cs.status == "lean" for cs in pair):
            answer = pair
            break
        if not answer:
            answer = pair
    cache[key] = (row, answer)
    return answer


def _branches(c: Content, sid: str, aid: str, branch_rows: dict, ac: dict | None = None) -> list[Row] | None:
    """The rows of ``sid`` under the axiom ``aid`` and under its negation, or None where the
    pair decides nothing: kept in ``branch_rows``, the space's (:func:`_case_axioms`)."""
    branches = branch_rows.get(aid, branch_rows)
    if branches is branch_rows:  # not asked yet, for any property of the space
        literals = (aid, '~' + aid)
        if any(_branch_adds_nothing(c, sid, a, ac) for a in literals):
            branches = None  # (a branch that decides nothing new leaves every property undecided)
        else:
            branches = [space_row(c, sid, (a,)) for a in literals]
            if any(branch.contradictions for branch in branches):
                branches = None
        branch_rows[aid] = branches
    return branches


#: Whether the cells of :func:`grid` and :func:`facts` are made by the Rust kernel
#: (``_query.row_cells``) from each space's row, and its derived cases found for all its
#: properties at once (:func:`_space_cases`, with ``RowResult.differs``), rather than property by
#: property (:func:`_grid_cells`, :func:`_fact_cells`, :func:`_row_cases`: the reference
#: implementations, which give the same cells: ``tests/test_content.py``).
NATIVE_GRID = hasattr(_query, "row_cells")


def _differing(c: Content, a: Row, b: Row) -> list[str]:
    """The properties of the content to which the rows ``a`` and ``b`` both give a value, and
    not the same one, in content order."""
    x, y = a.__dict__.get("_native"), b.__dict__.get("_native")
    if (x is not None and y is not None and x[3] is y[3] and "derivations" not in a.__dict__
            and "derivations" not in b.__dict__ and len(x[0]) == x[1].n_given and len(y[0]) == y[1].n_given):
        # (every fact the rows were given is about a property of their table: the kernel's
        # results say all that the rows do)
        properties = c.properties
        return [p for p in x[1].differs(y[1]) if p in properties]
    out = []
    for p in c.properties:
        u, v = a.known(p), b.known(p)
        if u is not None and v is not None and u[0] != v[0]:
            out.append(p)
    return out


def _space_cases(c: Content, sid: str, row: Row, ac: dict | None = None) -> dict[str, tuple[DerivedCase, ...]]:
    """:func:`_row_cases` of every property that ``row``, the row of ``sid`` in ZFC, gives no
    value, the space recording none: those that have cases, in content order. Kept with the
    row's identity (under ``(sid, None)``, with the cases :func:`_row_cases` keeps)."""
    cache = c.__dict__.setdefault('_derived_case_cache', {})
    hit = cache.get((sid, None))
    if hit is not None and hit[0] is row:
        return hit[1]
    if ac is None:
        ac = _axiom_cache(c)
    viable_aids, branch_rows = _case_axioms(c, sid, row, ac)[1:3]
    table: dict[str, tuple[DerivedCase, ...]] = {}
    settled: set[str] = set()  # the properties with a pair of cases verified in Lean
    values = c.spaces[sid].values
    for aid in viable_aids:
        branches = _branches(c, sid, aid, branch_rows, ac)
        if branches is None:
            continue
        literals = (aid, '~' + aid)
        recon_memo = ac.setdefault("reconstructible", {})
        ctbl = ac["closure_of"]
        closed_lits = []
        for a in literals:
            at = (a,)
            ca = ctbl.get(at)
            if ca is None:
                ca = ctbl[at] = tuple(sorted(axiom_closure(c, at)))
            closed_lits.append(ca)
        # (the properties the two rows decide differently: few, of hundreds)
        for pid in _differing(c, *branches):
            if pid in settled or pid in values or row.known(pid) is not None:
                continue
            ds = [branch.derivation(pid) for branch in branches]
            if not all(_reconstructible(c, sid, pid, (a,), STATUS_RANK[d.status], memo=recon_memo, closed_ax=ca)
                       for a, ca, d in zip(literals, closed_lits, ds)):
                continue
            pair = tuple(DerivedCase((a,), d.value, d.status, d) for a, d in zip(literals, ds))
            if all(cs.status == "lean" for cs in pair):
                table[pid] = pair
                settled.add(pid)
            elif pid not in table:
                table[pid] = pair
    if len(table) > 1:
        table = {pid: table[pid] for pid in c.properties if pid in table}
    cache[sid, None] = (row, table)
    return table


def _case_axioms(c: Content, sid: str, row: Row, ac: dict | None = None) -> tuple:
    """``(row, axioms, rows)`` for ``row``, the row of ``sid`` in ZFC: the axioms that, with
    their negations, may decide a property the row leaves open, and for those of them asked
    so far (by :func:`_row_cases`) the rows under the axiom and under its negation, or None
    where the pair decides nothing. Kept with the row's identity, as the cases themselves."""
    if ac is None:
        ac = _axiom_cache(c)
    sp_info = ac["space_info"].get(sid)
    if sp_info is None or sp_info[0] is not row:
        tree_cache = ac["space_tree_ax"]
        tree_info = tree_cache.get(sid)
        if tree_info is None:
            c_spaces = c.spaces

            def _compute_tree(space: str, visiting: set[str]) -> tuple[bool, frozenset[frozenset[str]], frozenset[str]]:
                hit = tree_cache.get(space)
                if hit is not None:
                    return hit
                if space in visiting or space not in c_spaces:
                    return (False, frozenset(), frozenset())
                visiting.add(space)
                sp = c_spaces[space]
                has_reqs = bool(sp.requires)
                csets: set[frozenset[str]] = set()
                caids: set[str] = set()
                for value in sp.values.values():
                    if value.cases:
                        for case in value.cases:
                            if case.axioms:
                                csets.add(frozenset(case.axioms))
                                caids.update(a.lstrip("~") for a in case.axioms)
                for arg in sp.args:
                    a_reqs, a_sets, a_aids = _compute_tree(arg, visiting)
                    if a_reqs:
                        has_reqs = True
                    if a_sets:
                        csets.update(a_sets)
                        caids.update(a_aids)
                visiting.remove(space)
                res = (has_reqs, frozenset(csets), frozenset(caids))
                if not visiting:
                    tree_cache[space] = res
                return res

            tree_info = _compute_tree(sid, set())
            tree_cache[sid] = tree_info
        has_reqs, case_sets, case_aids = tree_info
        if has_reqs:
            viable: tuple[str, ...] = ()
        elif not case_sets:
            plain_viable = ac["plain_viable"]
            if plain_viable is None:
                valid_pair = ac["valid_pair"]
                branch_has_thm = ac["branch_has_thm"]
                thm_axiom_sets = ac["thm_axiom_sets"]
                pv_list: list[str] = []
                for aid in sorted(ac["thm_aids"]):
                    ok = valid_pair.get(aid)
                    if ok is None:
                        ok = all(consistency_covered(c, (a,)) and not _contradictory(c, (a,))
                                 for a in (aid, "~" + aid))
                        valid_pair[aid] = ok
                    if not ok:
                        continue
                    both_active = True
                    for a in (aid, "~" + aid):
                        has_thm = branch_has_thm.get(a)
                        if has_thm is None:
                            cl = axiom_consequences(c, a)
                            has_thm = any(req <= cl for req in thm_axiom_sets)
                            branch_has_thm[a] = has_thm
                        if not has_thm:
                            both_active = False
                            break
                    if both_active:
                        pv_list.append(aid)
                plain_viable = ac["plain_viable"] = tuple(pv_list)
            viable = plain_viable
        else:
            candidates = sorted(case_aids | ac["thm_aids"])
            valid_pair = ac["valid_pair"]
            branch_has_thm = ac["branch_has_thm"]
            thm_axiom_sets = ac["thm_axiom_sets"]
            viable_list: list[str] = []
            for aid in candidates:
                ok = valid_pair.get(aid)
                if ok is None:
                    ok = all(consistency_covered(c, (a,)) and not _contradictory(c, (a,))
                             for a in (aid, '~' + aid))
                    valid_pair[aid] = ok
                if not ok:
                    continue
                both_active = True
                for a in (aid, '~' + aid):
                    has_thm = branch_has_thm.get(a)
                    if has_thm is None:
                        cl = axiom_consequences(c, a)
                        has_thm = any(req <= cl for req in thm_axiom_sets)
                        branch_has_thm[a] = has_thm
                    if not has_thm:
                        cl = axiom_consequences(c, a)
                        if not any(req <= cl for req in case_sets):
                            both_active = False
                            break
                if both_active:
                    viable_list.append(aid)
            viable = tuple(viable_list)
        sp_info = (row, viable, {})
        ac["space_info"][sid] = sp_info
    return sp_info


def _undetermined(c: Content, sid: str) -> tuple[Row, list[str]]:
    """The space's row in ZFC and the properties it gives no value, the space recording none."""
    row = space_row(c, sid)
    values = c.spaces[sid].values
    return row, [pid for pid in c.properties if pid not in row.derivations and pid not in values]


def prefetch_axiom_rows(c: Content, targets_by_ax: Mapping[str, Iterable[str]]) -> None:
    """Derive in parallel (via Rust threads) the ``(sid, axiom_literal)`` space rows listed in
    ``targets_by_ax`` (mapping ``axiom_literal -> sids``), respecting space construction depth."""
    if not (BATCH_ROWS and NATIVE_PROPAGATION and LAZY_ROWS and ROW_FACTS) or not targets_by_ax:
        return
    rows = c._rows
    known = c.spaces
    threads = ROW_THREADS or min(os.process_cpu_count() or 1, 8)
    depth: dict[str, int] = {}
    for sids_for_ax in targets_by_ax.values():
        for start in sids_for_ax:
            if start in depth or start not in known:
                continue
            stack = [(start, iter(known[start].args))]
            depth[start] = -1
            while stack:
                sid, args = stack[-1]
                for a in args:
                    if a in known and a not in depth:
                        depth[a] = -1
                        stack.append((a, iter(known[a].args)))
                        break
                else:
                    stack.pop()
                    below = [depth[a] for a in known[sid].args if a in known]
                    depth[sid] = -2 if any(d < 0 for d in below) else 1 + max(below, default=-1)
    max_depth = max((d for d in depth.values() if d >= 0), default=-1)
    if max_depth < 0:
        return
    ax_closures: dict[str, tuple[str, ...]] = {}
    req_cache: dict[str, tuple[str, ...]] = {}
    level_tasks: list[list[tuple[str, tuple[str, ...]]]] = [[] for _ in range(max_depth + 1)]
    seen_tasks: set[tuple[str, tuple[str, ...]]] = set()
    for a, sids_for_ax in targets_by_ax.items():
        base_ax = ax_closures.get(a)
        if base_ax is None:
            base_ax = ax_closures[a] = tuple(sorted(axiom_closure(c, (a,))))
        if any("~" + x in base_ax for x in base_ax if not x.startswith("~")):
            continue
        stack = list(sids_for_ax)
        while stack:
            sid = stack.pop()
            if sid not in known or depth.get(sid, -1) < 0:
                continue
            req = req_cache.get(sid)
            if req is None:
                req = req_cache[sid] = space_requirements(c, sid)
            axioms = base_ax if not req else tuple(sorted(axiom_closure(c, (*req, a))))
            if (sid, axioms) in seen_tasks or (sid, axioms, True) in rows:
                continue
            if req and any("~" + x in axioms for x in axioms if not x.startswith("~")):
                continue
            seen_tasks.add((sid, axioms))
            level_tasks[depth[sid]].append((sid, axioms))
            for arg in known[sid].args:
                if arg in known:
                    stack.append(arg)
    #: space: what it asserts under any axioms, or None if that depends on them
    zfc_facts_cache: dict[str, dict[tuple[str, str], Derivation] | None] = {}
    prefact_cache: dict[tuple[str, int], tuple[tuple[list, list, list, list], dict[str, Derivation]]] = {}
    for tasks in level_tasks:
        if not tasks:
            continue
        jobs = []
        for sid, axioms in tasks:
            key = (sid, axioms, True)
            if key in rows:
                continue
            try:
                sp = known[sid]
                args = [space_row(c, arg, axioms) for arg in sp.args if arg in known]
                if sid not in zfc_facts_cache:
                    varies = any(v.value == "independent" for v in sp.values.values())
                    zfc_facts_cache[sid] = None if varies else _asserted_facts(sp, (), c)
                own = zfc_facts_cache[sid]
                pf_cache = prefact_cache
                if own is None:
                    own = _asserted_facts(sp, axioms, c)
                    pf_cache = None
                out = _combine(sid, own, args, sp.operator, c, axioms, True, defer=True, _zfc_prefact=pf_cache)
            except Exception:  # noqa: BLE001
                continue
            if type(out) is tuple:
                jobs.append((key, out))
            else:
                rows[key] = out
        if jobs:
            for (key, _), row in zip(jobs, _derive_deferred([job for _, job in jobs], threads)):
                if row is not None:
                    rows[key] = row


def prefetch_case_branches(c: Content, sids: Iterable[str]) -> None:
    """Derive in parallel (via Rust threads) the non-skipped axiom-branch rows that
    :func:`_space_cases` / :func:`derived_case_table` / :func:`grid` will ask for."""
    if not (BATCH_ROWS and NATIVE_PROPAGATION and LAZY_ROWS and ROW_FACTS):
        return
    sids_list = list(sids)
    if len(sids_list) < 16:
        return
    prefetch_space_rows(c, sids_list)
    known = c.spaces
    rows_cache = c._rows
    case_cache = c.__dict__.get("_derived_case_cache")
    ac = _axiom_cache(c)
    targets_by_ax: dict[str, list[str]] = {}
    for sid in sids_list:
        if sid not in known:
            continue
        row = rows_cache.get((sid, (), True))
        if row is None:
            row = space_row(c, sid)
        if case_cache is not None:
            cached = case_cache.get((sid, None))
            if cached is not None and cached[0] is row:
                continue
        viable_aids = _case_axioms(c, sid, row, ac)[1]
        for aid in viable_aids:
            literals = (aid, '~' + aid)
            if any(_branch_adds_nothing(c, sid, a, ac) for a in literals):
                continue
            for a in literals:
                targets_by_ax.setdefault(a, []).append(sid)
    prefetch_axiom_rows(c, targets_by_ax)


@_without_collection
def derived_case_table(c: Content, sids: Iterable[str]) -> dict[tuple[str, str], tuple[DerivedCase, ...]]:
    """:func:`derived_cases` of every property of these spaces without a value, where there are
    any: what :func:`adopt_derived_cases` takes, so that the rows under each axiom (most of the
    work of :func:`grid` and :func:`all_facts`) can be derived in other processes."""
    sids_list = list(sids)
    prefetch_case_branches(c, sids_list)
    out = {}
    for sid in sids_list:
        if NATIVE_GRID:
            for pid, cases in _space_cases(c, sid, space_row(c, sid)).items():
                out[sid, pid] = cases
            continue
        row, pids = _undetermined(c, sid)
        state: dict = {}
        for pid in pids:
            cases = _row_cases(c, sid, pid, row, state)
            if cases:
                out[sid, pid] = cases
    return out


def adopt_derived_cases(c: Content, sids: Iterable[str],
                        table: Mapping[tuple[str, str], tuple[DerivedCase, ...]]) -> None:
    """Remember :func:`derived_case_table` of these spaces, computed for an equal content."""
    cache = c.__dict__.setdefault('_derived_case_cache', {})
    if NATIVE_GRID:
        by_space: dict[str, dict] = {}
        for (sid, pid), cases in table.items():
            by_space.setdefault(sid, {})[pid] = cases
        for sid in sids:
            cache[sid, None] = (space_row(c, sid), by_space.get(sid, {}))
        return
    for sid in sids:
        row, pids = _undetermined(c, sid)
        for pid in pids:
            cache[sid, pid] = (row, table.get((sid, pid), ()))


@dataclass(slots=True)
class Cell:
    space: str
    property: str
    value: str  # true / false / independent / unknown
    status: str | None  # for a known value: the weakest status it depends on
    derivation: Derivation | None
    recorded_unknown: bool  # an explicit value: unknown file
    sources: dict[str, Any]  # source id -> what it says (None: no comparable record)
    flags: list[str]
    #: for a recorded unknown: the open problem that asks it (the cell is *explained*), else None
    problem: str | None = None
    #: for a member of a family: the value is shown for the witness only, not for every parameter
    #: satisfying the member's hypothesis (:func:`witness_only`)
    witness_only: bool = False
    cases: tuple[DerivedCase, ...] = ()

    @property
    def explained(self) -> bool:
        """An open cell that a recorded open problem asks (publishable as an open question)."""
        return self.value == "unknown" and self.recorded_unknown and self.problem is not None


#: for the Rust kernel, which makes cells without calling the constructor (``_query.row_cells``):
#: the names of the fields, and the values of a cell in the kernel's order
_CELL_FIELDS = [f.name for f in fields(Cell)]
assert _CELL_FIELDS == ["space", "property", "value", "status", "derivation", "recorded_unknown", "sources",
                        "flags", "problem", "witness_only", "cases"]
_VALUE_NAMES = ("true", "false", "independent", "unknown")
_NO_CASES: dict = {}


def _case_statuses(table: Mapping[str, tuple[DerivedCase, ...]]) -> dict:
    """The derived cases of a space (:func:`_space_cases`) with the weakest status of each: what
    a cell with derived cases shows."""
    if not table:
        return _NO_CASES
    return {pid: (cases, min((cs.status for cs in cases), key=STATUS_RANK.get)) for pid, cases in table.items()}


def _pibase_value(refs: References, s: str, p: Property, deductions: dict) -> Any:
    """π-Base's value of ``p`` for its space ``s`` (asserted or deduced), or None if not comparable."""
    pb = refs.pibase
    lit = p.pibase_literal
    if pb is None or lit is None or s not in pb.spaces:
        return None
    q, positive = lit
    if s not in deductions:
        deductions[s] = pb.deduce(s)
    d = deductions[s]
    v = d.values.get(q)
    if v is None:
        return {"value": "unknown"}
    return {"value": "true" if v == positive else "false", "asserted": q in pb.asserted(s)}


def book_claims(*, book_sources: Mapping[str, Any] | None = None) -> dict[str, dict[tuple[int, str], Any]]:
    """Book layer -> (example number, property id) -> merged claim."""
    from .merged import merged_view
    from .sources import load_source

    out = {}
    for b in BOOKS:
        src = book_sources[b] if (book_sources is not None and b in book_sources) else load_source(SOURCES_DIR / b)
        out[b] = {(m.space, m.property): m for m in merged_view(src)}
    return out


_BOOK_VALUE = {"has": "true", "lacks": "false"}


@_without_collection
def grid(c: Content, refs: References | None = None, books: Mapping | None = None,
         spaces: Iterable[str] | None = None) -> list[Cell]:
    """Every (space, main property) cell, in content order, with what the sources say and flags.
    Secondary properties are not columns of the grid: see :func:`facts`. With ``spaces``, the
    cells of those spaces only, in the order given."""
    refs = refs or References()
    deductions: dict = {}
    cells = []
    main_properties = c.main_properties
    listed = list(c.spaces.items()) if spaces is None else [(sid, c.spaces[sid]) for sid in spaces]
    if NATIVE_GRID:
        prefetch_case_branches(c, [sid for sid, _ in listed])
        ac = _axiom_cache(c)
        pids, properties = list(main_properties), list(main_properties.values())
        pid_set = frozenset(pids)
        book_pids = [p.cross_ids.get("steen-seebach") for p in properties] if books is not None else ()
        pb = refs.pibase
        pb_spaces = pb.spaces if pb is not None else ()
        pibase_lits = [p.pibase_literal for p in properties] if pb is not None else ()
        pb_values_map: dict[str, dict[str, bool]] = (
            pb.deduce_values_batch(
                s for _, sp in listed for s in sp.pibase_ids if s in pb_spaces
            )
            if pb is not None and hasattr(pb, "deduce_values_batch")
            else {}
        )
        keep_masks: dict[int, list[bool]] = {}
        prop_idx_cache: dict[int, list[int | None]] = {}
        for sid, sp in listed:
            row = space_row(c, sid)
            # what the sources say, for a space that some source has
            pibase = sp.pibase_ids if pb is not None else ()
            numbers = (sp.cross_ids.get("steen-seebach") or ()) if books is not None else ()
            row_dict = row.__dict__
            cases_arg = _case_statuses(_space_cases(c, sid, row, ac))
            only_arg = witness_only(c, sid)
            shared_empty = not (pibase or numbers)
            if "derivations" not in row_dict:
                native = row_dict.get("_native")
                if native is not None and hasattr(native[1], "row_cells"):
                    given, res, prop_index, _ = native
                    p_indices = prop_idx_cache.get(id(prop_index))
                    if p_indices is None:
                        p_indices = [prop_index.get(p) for p in pids]
                        prop_idx_cache[id(prop_index)] = p_indices
                    made = res.row_cells(
                        Cell, _CELL_FIELDS, Derivation, STATUSES, _DERIVATION_FIELDS,
                        sid, pids, p_indices, given, sp.values, cases_arg, only_arg,
                        sp.family is not None, False, _VALUE_NAMES, shared_empty,
                    )
                elif native is not None and hasattr(native[1], "fill_only"):
                    given, res, prop_index, _ = native
                    mask = keep_masks.get(id(prop_index))
                    if mask is None:
                        mask = [False] * len(prop_index)
                        for p in pid_set:
                            pi = prop_index.get(p)
                            if pi is not None:
                                mask[pi] = True
                        keep_masks[id(prop_index)] = mask
                    row_derivs = {p: d for p, d in given.items() if p in pid_set} if given else {}
                    res.fill_only(row_derivs, mask, Derivation, STATUSES, _DERIVATION_FIELDS)
                    made = _query.row_cells(Cell, _CELL_FIELDS, sid, pids, sp.values, row_derivs,
                                            cases_arg, only_arg, sp.family is not None, False, _VALUE_NAMES, shared_empty)
                else:
                    made = _query.row_cells(Cell, _CELL_FIELDS, sid, pids, sp.values, row.derivations,
                                            cases_arg, only_arg, sp.family is not None, False, _VALUE_NAMES, shared_empty)
            else:
                made = _query.row_cells(Cell, _CELL_FIELDS, sid, pids, sp.values, row_dict["derivations"],
                                        cases_arg, only_arg, sp.family is not None, False, _VALUE_NAMES, shared_empty)
            if pibase:
                for s in pibase:
                    if s not in pb_spaces:
                        continue
                    d_vals = pb_values_map.get(s)
                    if d_vals is None:
                        d = deductions.get(s)
                        if d is None:
                            d = deductions[s] = pb.deduce(s)
                        d_vals = d.values
                    asserted = pb.asserted(s)
                    src_key = f"pi-base#{s}"
                    for cell, lit in zip(made, pibase_lits):
                        if lit is None:
                            continue
                        q, positive = lit
                        v = d_vals.get(q)
                        if v is None:
                            pv = {"value": "unknown"}
                        else:
                            pv = {"value": "true" if v == positive else "false", "asserted": q in asserted}
                        cell.sources[src_key] = pv
                        _flag(src_key, pv["value"], cell.value, cell.flags)
            if numbers:
                for cell, p, book_pid in zip(made, properties, book_pids):
                    if book_pid is None:
                        continue
                    for edition in BOOKS:
                        for n in numbers:
                            m = books[edition].get((n, book_pid))
                            if m is None:
                                continue
                            bv = _BOOK_VALUE.get(str(m.status), str(m.status))
                            cell.sources[f"{edition}#{n}"] = {"value": bv, "marks": dict(m.marks)}
                            _flag_book(f"{edition}#{n}", bv, book_notion(c, row, p, cell.value), cell.flags)
            cells += made
        return cells
    for sid, sp in listed:
        row = space_row(c, sid)
        only = witness_only(c, sid)
        state: dict = {}  # of _row_cases, for this space
        for pid, p in main_properties.items():
            v = sp.values.get(pid)
            d = row.derivations.get(pid)
            cases = _row_cases(c, sid, pid, row, state) if v is None and d is None else ()
            recorded_unknown = v is not None and v.value == "unknown"
            if v is not None and v.value == "independent":
                value, status = "independent", v.status
            elif cases:
                value, status = "independent", min((cs.status for cs in cases), key=STATUS_RANK.get)
            elif d is not None:
                value, status = ("true" if d.value else "false"), d.status
            else:
                value, status = "unknown", None
            sources: dict[str, Any] = {}
            flags: list[str] = []
            if refs.pibase is not None:
                # each π-Base space the row covers is compared with it, under its own key
                for s in sp.pibase_ids:
                    pv = _pibase_value(refs, s, p, deductions)
                    if pv is not None:
                        sources[f"pi-base#{s}"] = pv
                        _flag(f"pi-base#{s}", pv["value"], value, flags)
            book_pid = p.cross_ids.get("steen-seebach")
            if books is not None and book_pid is not None:
                for edition in BOOKS:
                    for n in sp.cross_ids.get("steen-seebach") or []:
                        m = books[edition].get((n, book_pid))
                        if m is None:
                            continue
                        bv = _BOOK_VALUE.get(str(m.status), str(m.status))
                        sources[f"{edition}#{n}"] = {"value": bv, "marks": dict(m.marks)}
                        _flag_book(f"{edition}#{n}", bv, book_notion(c, row, p, value), flags)
            cells.append(Cell(sid, pid, value, status, d, recorded_unknown, sources, flags,
                              v.problem if recorded_unknown else None,
                              sp.family is not None and value != "unknown" and (pid in only or d is None), cases))
    return cells


def facts(c: Content, sid: str, axioms: Iterable[str] = (), *, _secondary: Iterable[str] | None = None,
          _ac: Any = None, _idx_cache: dict[int, list[int | None]] | None = None) -> list[Cell]:
    """The facts of a space: every secondary property whose value for it is known (asserted in a
    value file of the space, or derived through the theorems), as cells (``sources`` and ``flags``
    empty), positive values first, then negative and independent ones, each group in content
    order. A secondary property with no known value is simply absent; an explicit
    ``value: unknown`` file is listed as ``unknown``."""
    axioms = tuple(axioms)
    sp = c.spaces[sid]
    row = space_row(c, sid, axioms)
    only = witness_only(c, sid, axioms)
    member = sp.family is not None
    if NATIVE_GRID:
        # (the derived cases are asked of the row in ZFC, which ``row`` is without axioms)
        cases = _case_statuses(_space_cases(c, sid, row, _ac)) if not axioms else _NO_CASES
        sec_pids = _secondary if type(_secondary) is list else list(
            c.secondary_properties if _secondary is None else _secondary
        )
        row_dict = row.__dict__
        if "derivations" not in row_dict:
            native = row_dict.get("_native")
            if native is not None and hasattr(native[1], "row_cells"):
                given, res, prop_index, _ = native
                if _idx_cache is not None:
                    p_indices = _idx_cache.get(id(prop_index))
                    if p_indices is None:
                        p_indices = [prop_index.get(p) for p in sec_pids]
                        _idx_cache[id(prop_index)] = p_indices
                else:
                    p_indices = [prop_index.get(p) for p in sec_pids]
                return res.row_cells(
                    Cell, _CELL_FIELDS, Derivation, STATUSES, _DERIVATION_FIELDS,
                    sid, sec_pids, p_indices, given, sp.values, cases, only,
                    member, True, _VALUE_NAMES, True,
                )
        return _query.row_cells(Cell, _CELL_FIELDS, sid, sec_pids,
                                sp.values, row.derivations, cases, only, member, True, _VALUE_NAMES, True)
    state: dict = {}  # of _row_cases, for this space (row is its row in ZFC where it is asked)
    out = []
    values, derivations = sp.values, row.derivations
    for pid in (c.secondary_properties if _secondary is None else _secondary):
        v = values.get(pid) if values else None
        d = derivations.get(pid)
        if v is not None and v.value == "independent":
            out.append(Cell(sid, pid, "independent", v.status, d, False, {}, [], witness_only=member))
        elif d is not None:
            out.append(Cell(sid, pid, "true" if d.value else "false", d.status, d, False, {}, [],
                            witness_only=pid in only))
        elif not axioms and v is None and (cases := _row_cases(c, sid, pid, row, state)):
            out.append(Cell(sid, pid, "independent", min((cs.status for cs in cases), key=STATUS_RANK.get),
                            None, False, {}, [], witness_only=member, cases=cases))
        elif v is not None and v.value == "unknown":
            out.append(Cell(sid, pid, "unknown", None, None, True, {}, [], v.problem))
    order = {"true": 0, "false": 1, "independent": 2, "unknown": 3}
    return sorted(out, key=lambda x: order[x.value])  # stable: content order within each group


@_without_collection
def all_facts(c: Content) -> list[Cell]:
    """:func:`facts` of every space, in content order (for looking up the premises of derivations
    that pass through secondary properties, together with :func:`grid`)."""
    secondary = list(c.secondary_properties)
    ac = _axiom_cache(c) if NATIVE_GRID else None
    idx_cache: dict[int, list[int | None]] = {}
    return [x for sid in c.spaces for x in facts(c, sid, _secondary=secondary, _ac=ac, _idx_cache=idx_cache)]


def book_notion(c: Content, row: Any, p: Property, value: str) -> str:
    """Our value of the book's notion of ``p``: ``value`` itself, or, for a property with
    ``book_bundles``, its conjunction with the bundled properties' values in ``row`` (false if any is
    false, true if all are true, else unknown)."""
    if not p.book_bundles:
        return value
    vals = [value]
    for q in p.book_bundles:
        known = row.known(q)
        vals.append("unknown" if known is None else ("true" if known[0] else "false"))
    if "false" in vals:
        return "false"
    return "true" if all(v == "true" for v in vals) else "unknown"


def _flag_book(source: str, theirs: str, ours: str, flags: list[str]) -> None:
    """As :func:`_flag`, for the book, whose dash (the property is inapplicable to the space) is read
    as false: a property that only makes sense for a subclass of spaces is false outside it. So a dash
    is flagged only where we say true."""
    if theirs == "inapplicable":
        if ours == "true":
            flags.append(f"{source} says inapplicable (so false), we say true")
        return
    _flag(source, theirs, ours, flags)


def _flag(source: str, theirs: str, ours: str, flags: list[str]) -> None:
    if theirs == "unknown" or ours == "unknown":
        return
    if theirs in ("true", "false") and ours in ("true", "false"):
        if theirs != ours:
            flags.append(f"{source} says {theirs}, we say {ours}")
    elif theirs != ours:
        flags.append(f"{source} says {theirs}, we say {ours}")


def cell_json(cell: Cell) -> dict:
    d = cell.derivation
    out: dict[str, Any] = {"space": cell.space, "property": cell.property, "value": cell.value, "status": cell.status}
    if d is not None:
        out["derivation"] = (
            ({"asserted": True, "family": d.family} if d.family else {"asserted": True})
            if d.asserted
            else {"theorem": d.theorem, "premises": [f"{s}:{literal_str((p, v))}" for s, p, v in d.premises]}
        )
    if cell.witness_only:
        out["witness_only"] = True
    if cell.recorded_unknown:
        out["recorded_unknown"] = True
        if cell.problem is not None:
            out["problem"] = cell.problem
    out["sources"] = cell.sources
    out["flags"] = cell.flags
    return out


def grid_totals(cells: Iterable[Cell]) -> dict:
    from collections import Counter

    cells = list(cells)
    by_value = Counter(c.value for c in cells)
    by_status = Counter(c.status for c in cells if c.status is not None)
    return {
        "cells": len(cells),
        "by_value": {v: by_value.get(v, 0) for v in VALUES},
        "by_status": {s: by_status.get(s, 0) for s in STATUSES},
        "asserted": sum(1 for c in cells if c.derivation is not None and c.derivation.asserted),
        "derived": sum(1 for c in cells if c.derivation is not None and not c.derivation.asserted),
        "flagged": sum(1 for c in cells if c.flags),
        # cells of members of families shown for the witness only (not for every parameter of the hypothesis)
        "witness_only": sum(1 for c in cells if c.witness_only),
        # Keep the established API keys: researched open problems and other unknown cells.
        "open_explained": sum(1 for c in cells if c.explained),
        "open_unexplained": sum(1 for c in cells if c.value == "unknown" and not c.explained),
    }


def grid_problems(cells: Iterable[Cell]) -> list[str]:
    """Partial profiles are valid: absent cells need no placeholder or open problem.

    Retained for callers of the former completeness check. Record validation and
    study checks enforce correctness and the coordinates their certificates need.
    """
    return []


def main(argv: list[str] | None = None) -> int:
    from .slices import main as slices_main

    return slices_main(argv)


if __name__ == "__main__":
    import sys

    sys.exit(main())
