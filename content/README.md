# The canonical layer

`content/` is our own body of knowledge: properties, spaces, operators on spaces, theorems,
axioms beyond ZFC, slices (studies) and open problems, plus the front page's introduction and
featured items (`home.md`). Each item is a Markdown file with YAML front matter (structured
fields) and a Markdown + LaTeX body (prose, in our own words). The sources under
`data/sources/` (the second edition of *Counterexamples in Topology*, the π-Base snapshot) are
evidence cited by this layer, never truth: every value and theorem carries a **verification
status**, recorded separately from who else claims it, and Lean (against Mathlib) is the arbiter.

Tooling: `topology_by_example.content` (loader, validator, derivation, grid) and
`topology_by_example.slices` (the slice algorithm, its check, the status roll-up, the CLI:
`uv run python -m topology_by_example.content check|decide|table|status|grid|space`).

**Prose:** the bodies are mathematical exposition for a reader, written to
[`STYLE.md`](STYLE.md) (audience, page structure, links, typesetting). They never contain
project-internal framing (slices, base spaces, rows, "asserted"/"derived"), inline citations
(those go in `references`, shown at the bottom of every page) or references to the Lean
formalisations (the site links each page to its Lean proof). Reader-facing prose is written or polished in one pass and
its mathematical content is checked in a separate, independent pass by the strongest model
available; a prose rewrite never touches the front matter. Wording is reviewed in context.
Names, aliases, forms, axiom labels and reference notes may carry inline TeX (`$G_\delta$`): the
site typesets it wherever they are shown and derives a plain-text form for tab titles and hover
text. Mathematics in them, as in the bodies, is written in TeX, not as `G_δ` or
`𝔱 = ℵ₁` (STYLE.md, "Mathematical typesetting").

Licence: the prose bodies are CC BY 4.0; the structured front matter is Apache-2.0 or CC BY 4.0
at your option (see `../LICENSING.md`).

## Ids and files

Every id is a kebab-case slug (`^[a-z0-9]+(-[a-z0-9]+)*$`), stable once published, and unique
across all kinds. The id is the file name (or, for a space, the directory name); it is not
repeated in the front matter. Unknown front-matter fields are errors. A result about a space is
named by its space and its own id (`<space>/<id>`); its id need only be unique among that space's
results.

```
properties/<id>.md
spaces/<id>/index.md          the space
spaces/<id>/<property-id>.md  a value we assert directly about the space (or an open question)
spaces/<id>/results/<id>.md   a result about the space (its own theory; shown on its page)
families/<id>/index.md        a parameterised family of spaces (its members are spaces/<id>/)
families/<id>/values/<id>.md  a value for every member whose parameters satisfy given conditions
families/<id>/results/<id>.md a result about the family (its own theory; shown on its page)
profile-families/<id>.md      a family of existence proofs for unions of changes to a profile
operators/<id>.md
theorems/<id>.md
axioms/<id>.md
slices/<id>.md
problems/<id>.md
glossary/<id>.md              a standalone glossary concept (not already a property, space, family, operator, cardinal or axiom)
conditions.yaml               side conditions theorems may carry ("X is nonempty")
consistency.yaml              sets of axiom literals known to be jointly consistent
property-order.yaml           the main properties, most basic first (breaks ties between reasons)
property-groups.yaml          named groups for the main properties no study lists (the grid's columns)
space-groups.yaml             named groups of spaces, in order (the grid's rows and the spaces index)
```

Spaces being prepared live outside this directory, in `../staging/spaces/<id>/` (see "Adding a
space"); the loader never reads them.

## Verification status

`status` is one of

- `claimed`: taken from sources; we have no proof of our own. Must cite `sources`.
- `proved`: the body contains a complete prose proof, checkable by a competent topologist.
- `lean`: verified in Lean. `lean` then names the proof: a declaration (fully qualified), or
  `instance` (Mathlib's instance search proves it). An optional `lean_proof` gives a Lean term
  to use instead (e.g. when a structure must be installed by hand first).

`lean` (on a theorem or value) is present exactly when the status is `lean`.
`sources` (optional except for `claimed`) is a list of `{source: <id in
data/sources/index.yaml>, locator: <free text>}`.

## References

Every record (property, space, value file, theorem, operator, axiom, slice) may have
`references`, the bibliography shown at the bottom of its page:

```yaml
references:
  - {source: steen-seebach-2e, locator: "Example 51", note: "as the right half-open interval topology"}
  - {source: engelking, locator: "Section 3.8, p. 192", note: "defines Lindelöf spaces to be regular"}
```

`source` is an id in `data/sources/index.yaml`; `locator` (required, non-empty) says where in it
("Example 48", "p. 22", "Theorem 4.1.16", a π-Base id); `note` (optional) says what the
reference is for ("definition", "source of this proof"). *Counterexamples in Topology* is cited
as its second edition, `steen-seebach-2e`, the only edition the project uses; a source id that is
not in the bibliography is an error here and in `sources`.

Do not repeat what the cross-ids already say: the page also lists the references they imply
(a property's book id: the page of its definition in the second edition; a space's book
example numbers: "Example N"; π-Base ids, with links), then the `sources`, merged with the
explicit ones by (source, locator). `topology_by_example.content_references.record_references`
returns that list for the site (bibliographic fields, locator, note, link). Mathlib cross-ids
are not references.

## Properties: `properties/<id>.md`

| field | |
|---|---|
| `name` | display name |
| `aliases` | list of other names |
| `role` | `main` (the default) or `secondary`; see below |
| `counted` | optional, `true` by default; `false` keeps a property out of the global bounds; see below |
| `cross_ids` | `steen-seebach`: book property id (in `data/sources/steen-seebach-2e/properties.yaml`; the key names the book); `pi-base`: `P000000`, or `"~P000000"` when the property is the *negation* of π-Base's (π-Base's value is then negated wherever it is compared, and the book--π-Base crosswalk must map the book id to that negated literal); `mathlib`: the Mathlib declaration (must be recorded in the Mathlib crosswalk) |
| `lean` | the property as a Lean `Prop` in a space variable `X`, e.g. `FirstCountableTopology X`. Mathlib's definition is canonical where one exists, and must equal the Mathlib crosswalk's expression for the book id (with `book_bundles`, that expression is the conjunction) |
| `book_bundles` | optional: the properties the book builds into its notion, e.g. `[t2]` where the book defines the property for Hausdorff spaces only. The book's column is then this property *and* those: the grid compares the book's mark with the conjunction of our values (false if any is false, true if all are true, else unknown), so the book is not pinned as differing where it is right about its own notion; the Mathlib crosswalk's expression for the book id must be the conjunction of the Lean expressions (in any order), and the π-Base crosswalk's formula exactly this property's π-Base literal with the bundled properties'. Our own property stays unbundled (a terminology note in its body says what the book bundles) |
| `forms` | required: the property's grammatical forms, which the site's generated sentences use (see "Grammatical forms") |
| `lean_invariant` | optional: the Lean declaration proving the property invariant under homeomorphism, `∀ {X Y} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y), P X ↔ P Y` with `e` its only explicit argument (the fixed verifier states it at `X : Type u`, `Y : Type v`); the hand-written lemmas are in `lean/TopologyByExample/Theorems/HomeomorphInvariance.lean`. A characterisation induces clauses only for properties that have one (see "Characterisations") |
| `definition_note` | optional, for the content checker and never shown to readers: when the prose definition is an equivalent form of the `lean` one (countable open covers for a definition through filters, say), `{note, lean}`: `note` says how they differ, `lean` lists the declarations that prove the equivalence (the fixed verifier confirms that they exist). Record it wherever the equivalence is more than an unfolding of the definitions |

### Grammatical forms

The site writes sentences about properties ("because it is separable but not second countable",
"Spaces that satisfy the countable chain condition", "Lindelöf and metrizable but not separable")
from forms recorded on each property, never from its name. `forms` is a mapping:

| key | | example |
|---|---|---|
| `predicate` | required: said of one space | `is separable`; `satisfies the countable chain condition` |
| `negation` | required: its negation | `is not separable`; `does not satisfy the countable chain condition` |
| `plural` | required: said of several spaces | `are separable`; `satisfy the countable chain condition` |
| `plural_negation` | required: its negation | `are not separable`; `do not satisfy the countable chain condition` |
| `adjective` | the property as an adjective, for lists and combinations | `separable`, `first countable`, `Lindelöf` |
| `noun` | instead of `adjective`, where none reads naturally | `countable chain condition`, `countable extent` |

Exactly one of `adjective` and `noun` is given; unknown keys are errors. For example:

```yaml
forms:
  adjective: separable
  predicate: is separable
  negation: is not separable
  plural: are separable
  plural_negation: are not separable
```

```yaml
forms:
  noun: countable chain condition
  predicate: satisfies the countable chain condition
  negation: does not satisfy the countable chain condition
  plural: satisfy the countable chain condition
  plural_negation: do not satisfy the countable chain condition
```

Where the predicates are exactly "is/are (not) <adjective>", several properties share the verb ("is
Lindelöf and metrizable but not separable"); otherwise each is written in full ("is separable but
does not have countable extent"), so an adjective need not match the predicate (completely linearly
orderable: `is the order topology of a complete linear order`). Side conditions
(`conditions.yaml`) carry the same `forms` (`is nonempty`, `is empty`), and the positive and
negative halves are judged separately. A space records its name as the subject of a sentence in
`forms: {subject: "the Sorgenfrey line"}` (see "Spaces").

**Reasons.** On the site, a derived value is explained by the premises of the last step of its
derivation, linked to the derivation: "because it is separable" (an implication), "because it is
separable but not second countable" (an implication used by contraposition: the hypotheses that
hold, then the conclusion that fails), "because the Sorgenfrey line is not compact" (a transfer
theorem: the argument spaces, with the side conditions the step uses; a side condition is named only
when the clause applied needs it, so the forward clause of a theorem with `forward_lean` names none).
A side condition that another premise about the same space implies (its `implied_by`, see "Side conditions") is left out of this short
reason, though the full derivation still lists it; one that is not implied joins with "and" ("is
nonempty and separable"), "but" being kept for the contrast between properties that hold and
properties that fail. Where several derivations give a value, the one shown is chosen by status,
then depth, then premises: a value has the best status any of its derivations has (it is
Lean-verified if one derivation is entirely Lean-verified), and among the derivations with that
status, one that uses no clause induced by a characterisation wherever there is one (see
"Characterisations": an induced clause gives a value only where the content's own theorems give none
at that status, since "because it is infinite" says more about why a space has two points than
"because it is not compact, and every space with at most one point is"), and among those the
shallowest (fewest steps back to directly proved values, of main or secondary properties, and the
values of a construction's arguments), then one whose last step has the fewest premises about secondary properties, then
the fewest premises, then the one whose premises come earliest in the canonical order of the main
properties, then the theorem id. The canonical order is `property-order.yaml`, a list of every main
property exactly once, most basic first (the separation axioms from T₀ up, then the countability
properties, then the compactness ones; within each group the weaker or more elementary property
first, as Hausdorff before normal, first countable before second countable, compact before
σ-compact): the premises' positions, sorted, are compared lexicographically, and secondary
properties come after every main one. So a space that is neither Hausdorff nor perfectly normal is
"not metrizable because it is not Hausdorff". A new main property is added to the list where it
fits. Subjects with the
same premises share a plural clause ("$X$ and $Y$ are compact"). Values proved directly or
independent of ZFC read "proved directly".

Body: the definition (with standard equivalent formulations), then, if needed, a
**Conventions** section on other names and other authors' variants of the definition, stated
as terminology, with the citations in `references`.

### Main and secondary properties

A **main** property is one of the properties the project is building a complete theory of: a
column of the grid and of slices. A space may have unknown values in these columns. A **secondary**
property (`role: secondary`) carries intermediate facts: it is used by the proofs of values and
theorems about main properties, but it is not (yet) a subject of the theory itself. Typical
examples are properties whose negation is uninteresting (being the order topology of a complete
linear order) and properties that may become main properties of a later slice (R₀, hereditarily
Lindelöf), which are secondary until then and are promoted by changing `role` (as compact and
regular were).

A secondary property is a full property record (definition body, `lean` expression, cross-ids,
references), with these differences:

- it is never a column of the grid (`grid`) or of a slice's table; a slice's `properties` may list
  only main properties (`content check` fails otherwise);
- a property with no known value has no fact entry unless an optional `value: unknown`
  record supplies notes;
- theorems (implications and transfer theorems) may mention it anywhere, and derivations of main
  values may pass through it.

A property can also be **uncounted** (`counted: false`). Use this for a property that is worth having
in statements and proofs while the vocabulary of the bounds stays fixed. It has values, theorems, transfer laws
and a page like any other, and derivations pass through it, so it can still rule out or realise combinations of
the counted properties. But:

- the global bounds (`tools/scoring.py snapshot`, `tools/profile_dag.py global`, `tools/bounds_gain.py`) and the
  full-cube results project it away, using `Content.counted_properties`;
- a property on the scoring list (`data/bounds-history/properties.yaml`) cannot be uncounted. Dropping some
  from that list was a one-off that recomputed the history (`data/row-awards/README.md`, "Dropping
  properties from the bounds").

A main property can be uncounted too. It keeps its column of the grid. Slices may list uncounted properties
under the usual rules for their role.

To start counting a property that was never on the scoring list, delete the field. The public bounds then
include it from the next snapshot, and it counts for awards after its admission (`data/row-awards/README.md`).

A space's values of secondary properties are its **facts**. A fact is stored exactly like any
other directly proved value (`spaces/<id>/<property>.md`, with `value`, `status`, `lean` and a
proof body) or derived by the theorems; a derivable fact may also be stored with its own proof.
`topology_by_example.content.facts(content, space)` lists a space's facts: every secondary
property whose value for it is known (directly proved or derived, as a `Cell` with its
derivation and status), positive values first, then negative and independent ones, then
explicit open questions. `all_facts(content)` gives the facts of every space, the companion of
`grid` for looking up the premises of a derivation that passes through a secondary property.
`space_row` derives both kinds of value; `grid`, the slice tables and the status roll-up are over
main properties only (the roll-up reports the theorems and facts outside the slice that its
spaces' rows depend on under `supporting_theorems` and `facts`).

**The slice's theory is guarded.** A slice's implications are a statement about its (main)
properties. The slice check projects **all** ZFC implications of the content, including those
through secondary properties, onto the slice's properties (with the SAT projection of
`topology_by_example.enumerate`) and fails if they rule out a row that the slice's implications
allow: such a consequence is either an error or a missing basis theorem. The problem names the
constraint, the theorems that give it and the affected rows.

### Property groups: `property-groups.yaml`

The grid's columns and the properties index group the main properties by the study that works out
their combinations. A main property that no (published) study lists goes into a named group of
`property-groups.yaml`, a list of `{id, name, properties}` ("Further compactness properties"):
the groups follow the studies, in the file's order, each with its properties in the listed order;
a main property in no study and no group is shown under "Other properties". Ids are kebab-case and
distinct, names non-empty (inline TeX allowed), and each property a main property listed in at most
one group (`content check` fails otherwise). A grouped property that a study later lists is shown
with the study; remove it from its group then. In a publishing build a property that only
in-progress studies list is secondary, so its group entry is ignored there.

The properties index draws the implications between single main properties as one diagram per
study's group of columns. A named group may carry `diagram: <id>`, a study id or the id of an earlier
group: its properties are then drawn in that study's (or group's) diagram rather than in one of
their own (`content check` fails on an id that is neither). The implications from a property of one
diagram to a property of another are listed after the diagrams.

## Spaces: `spaces/<id>/index.md`

| field | |
|---|---|
| `name`, `aliases` | |
| `cross_ids` | the source spaces the row covers: `steen-seebach`, a list of book example numbers (second edition); `pi-base`, a π-Base space id `S000000` or a list of them (`[S000003, S000219]`: a row covers several π-Base spaces when it holds for every parameter of a family's member, see "Members"). Each π-Base id must be in the snapshot, and on **one space only** (the row it is compared with); a book example number may be on several spaces (a book example that is a family can be split into several members). Where the book--π-Base crosswalk maps the listed book examples, each π-Base id must be among their counterparts |
| `construction` | `base`, or `{operator: <operator id>, args: [<space id>, ...]}` |
| `requires` | optional list of axiom literals (`ch`, `~ch`) the space's construction needs beyond ZFC |
| `conditions` | optional list of side conditions established for the space, each `{condition: <id in conditions.yaml>, status, lean?, lean_proof?}` (see "Side conditions"); a `lean` one is checked by the catalogue verifier at the space's Lean type |
| `lean` | `null` until formalised, else `{type: <Lean type with its topology instance>, module: <module>}` |
| `forms` | `{subject: <the name as the subject of a sentence>}` ("the Sorgenfrey line", "the first uncountable ordinal"); required for a space that is an argument of another space's construction, since the site names it in reasons ("because the Sorgenfrey line is separable"); a member of a family may give `example_name` instead (see "Members") |

Construction requirements are inherited from every argument, including through nested
constructions. Row deduction uses these assumptions locally; a witness search may use the
space only in a context that supplies them. The site displays the inherited assumptions too.
The combined requirements must have a recorded consistency justification.

The catalogue verifier binds these assumptions explicitly. For `requires: [ch]`, a `lean_proof`
may refer to `required_pos_ch`; for `~ch`, use `required_neg_ch`. The space's `lean.type`
may also refer to these names. For other axiom identifiers, each non-ASCII-alphanumeric
character is encoded as its hexadecimal code point between underscores (for example,
`a-b` becomes `required_pos_a_2d_b`). These binders apply to topology, value, condition
and member-witness checks. Independent cases retain their own ordered implication
hypotheses inside this context, and their axioms must be consistent with the construction
requirements. Characterisations and Lean slice base-space checks currently reject spaces
with construction requirements.

Body: a self-contained definition and a short description.

### Space groups: `space-groups.yaml`

The grid's rows and the spaces index are ordered by kind: `space-groups.yaml` (optional) is a list
of `{id, name, spaces}` ("Ordinals and ordered spaces"), in reading order, each with its entries in
order. An entry is a space id or a family id, which stands for all the family's members (in their
`order`); a member is never listed by itself, and an entry is listed at most once (`content check`
fails otherwise, and on an id that is neither a space nor a family). Each group is a heading row of
the grid that folds its rows, and a section of the spaces index. The spaces in no group follow under
"Other spaces", so a new space never breaks the build; add it to its group. Without the file the rows
are in the order of the studies' basic examples, each space after its arguments, then the rest by id.

### Values: `spaces/<id>/<property-id>.md`

One file per value we **assert directly**, of a main property or (a fact) of a secondary one:

| field | |
|---|---|
| `value` | `true`, `false`, `independent` or `unknown` |
| `cases` | for `independent` only: at least two `{axioms: [<axiom literal>, ...], value: true/false, status, lean?, lean_proof?}`, with both values (see "Independent values") |
| `status`, `lean`, `lean_proof`, `sources` | as above (none of them for `unknown`; for `independent`, `status`, `lean` and `lean_proof` belong to the cases) |
| `problem` | for `unknown` only, optional: the id of the open problem (`problems/<id>.md`) that asks this cell; the problem must be `open` and list the cell under `cells` |

Body: the proof (complete when `proved`), or a sketch (where the claim comes from goes in
`sources` and `references`, not the prose).

**Derived values.** A space's full row is derived from its asserted values,
its construction (the operator's transfer theorems applied to its arguments' rows) and the
implications, by unit propagation; each derived value records the theorem and premises that give
it, and its status is the **weakest** status among everything it depends on (a value derived
through a `claimed` theorem is only `claimed`). The row needs only the values from which it
follows; a value that is also derivable may still be stored when it has its own checked proof,
but not just to restate an implication in prose. Prefer the strongest natural fact for a negative
value. An asserted value that contradicts the theorems is an error.

**Factoring.** A space's proof is a specific fact about the space plus general theorems. When the
natural proof of a value is "the space has property $Q$, and every space with $Q$ has $P$", record
$Q$ as a fact of the space (introducing $Q$ as a secondary property if it is not yet a property,
preferring established properties with π-Base or Mathlib names), state "$Q \Rightarrow P$" as a
theorem, and do not store $P$: it is derived. A general argument is a theorem, never inlined in
a value proof. A value whose proof is genuinely about the particular space stays direct.

Missing property values are **currently unknown**. They need no value file or researched
open problem. An optional `value: unknown` record may hold notes, with no `status`, `lean`
or `lean_proof`. It is an error if the theorems already derive its value. Unknown values
assert nothing and never enter derivations, so missing properties outside a study's
coordinates do not affect that study.

**Researched open questions.** To link an unknown cell to an actual research question,
add `problem: <id>` and list the cell under that problem's `cells`. The check requires the
links to agree and the problem to be open. Such a cell is *explained*: publication links
it to the problem and calls it an open question. Other missing cells are labelled
currently unknown, without suggesting that the literature leaves them open. Both kinds
are compatible with a published partial profile. The existing `open_explained` and
`open_unexplained` roll-up keys retain these separate counts. A solved problem's cells
must record their proved values; several cells may share one problem.

### Independent values

A value that is **independent of ZFC** records, for each extension of ZFC it knows about, the value
there, as `cases`. Each case carries its own verification, like any other value: `status`, and
with status `lean` the declaration `lean` that proves it, of the form *axiom statement → property*
or *axiom statement → not property* (the statements of the case's axioms as hypotheses, in order;
for `~<id>` the negation of the axiom's `lean` statement), or a term `lean_proof`. For example:

```yaml
value: independent
cases:
  - axioms: [tower-number-aleph-one]
    value: true
    status: lean
    lean: TopologyByExample.FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq
  - axioms: [~tower-number-aleph-one]
    value: false
    status: lean
    lean: TopologyByExample.FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne
```

The value's own status is the **weakest** of its cases' (so it is `lean`, and listed by a
publishing build, exactly when every case is). The validator requires every case to assume at
least one literal, each a recorded axiom (whose record cites the consistency of the literal used:
"consistency", or "consistency of the negation" for `~<id>`), jointly consistent (see "Joint
consistency"); cases with both values; any two cases with different values to have contradictory
axioms (a literal and its negation, through Lean-verified axiom implications); a Lean statement
for every axiom of a `lean` case; and no case to contradict the theorems under its axioms. An
independent value is an error if the theorems derive the property in ZFC.

In ZFC an independent value contributes nothing to the derivation. Under axiom literals,
`space_row(content, space, axioms)` (and `evaluate`) close the literals under the Lean-verified
axiom implications, apply the theorems whose axioms are among them, and give an independent value
the value of a case whose axioms are among them (the derivation records the case's axioms as
`Derivation.case`). So a space with an independent value can be a conditional example (a slice's
`conditional_spaces`) with no further record. The fixed verifier checks each
`lean` case. The site shows the cell as independent of ZFC, and the space's page lists the cases,
each with the axioms it assumes, its own "See it in Lean" link, and (in a drafts build) a label on
the cases not yet formalised.

### Results: `spaces/<id>/results/<id>.md`

A space's own theory: results about that one space that are of interest in themselves ("every
compact subset of the Sorgenfrey line is countable"), whether or not any proof cites them. They
are shown in a **Results** section of the space's page, each with an anchor, and have no page of
their own; they are not listed among the theorems. Their semantics are those of a general theorem
(see "Theorems"): stated in prose, proved by a named Lean declaration, **never used by the
derivation of rows**.

| field | |
|---|---|
| `name` | a short title for the reader ("Compact subsets are countable"); may contain TeX |
| `status` | `claimed`, `proved` or `lean`, as above (`claimed` must cite `sources`) |
| `lean` | with status `lean` (and only then): the declaration that proves it (no `instance`, no `lean_proof`); the space must have a Lean type |
| `axioms` | optional: axiom literals beyond ZFC it assumes (taken as hypotheses of the declaration; jointly consistent, as for theorems) |
| `order` | optional integer: its position on the page; results with an `order` come first, by it, then the rest by id |
| `sources`, `references` | as for other records |

Body: `## Statement` (required) and `## Proof`, as for a general theorem: the statement must say
exactly what the Lean declaration says (the content checker's responsibility). The fixed verifier
confirms that the declaration exists and depends only on the standard axioms. Proofs anywhere cite
a result by a relative link to its file (`[…](results/<id>.md)` from the space's value pages,
`[…](../<space>/results/<id>.md)` from another space's page, `[…](../spaces/<space>/results/<id>.md)`
from a theorem page); the site turns it into a link to the result's section, and the build fails
on a link to a result that does not exist. A publishing build shows only `lean` results; a link to
another one is shown as plain text, and `--drafts` shows it labelled. Under a result that other
prose cites, the site adds a "Used in" line listing those places. A general argument still
belongs in a general theorem (see "Factoring").

## Families of profiles: `profile-families/<id>.md`

A [profile family](profile-families/independent-projection.md) gives existence
proofs for a list of properties. It need not name the individual spaces.
Use `status: lean` and the following fields.

| Field | Meaning |
| --- | --- |
| `initial` | Ordered, distinct property literals. A leading `~` means false. |
| `fixed` | One-based positions whose signs must stay unchanged. |
| `property` | Lean predicate indexed by the zero-based position, checked against each property definition. |
| `seed` | Lean proposition on a list of one-based positions. |
| `realise` | Proof of `TopologyByExample.UnionProfileFamily` for the recorded predicate, seed, negative positions and fixed positions. |
| `generators` | Records with `changes` (nonempty lists of distinct non-fixed positions), `lean` (proof of the seed for that list) and optional `axiom` (a single signed hypothesis on the proof). |

The realisation theorem gives a space for each finite selection, including
the empty selection. Reverse a sign exactly once if any selected generator
mentions its position. The external [profile tools](../docs/verification.md)
use this rule without creating a space record for each selection.

## Families of spaces: `families/<id>/`

Many examples come in families with a parameter: the discrete topology on a set $X$, the cofinite
topology, particular-point topologies, ordinal spaces. A **family** is a record of its own; its
**members** are spaces of the grid, each standing for every parameter that satisfies its
**hypothesis**. Different members may have different rows, but all go to the family's one page.
Only enough parameters to give each distinct row are recorded; nothing is claimed about the
parameters no member covers.

### The family: `families/<id>/index.md`

| field | |
|---|---|
| `name`, `aliases` | as for a space |
| `parameters` | the parameters in words, one line, may carry TeX (`a set $X$`) |
| `conditions` | named conditions on the parameters: a list of `{id, statement, lean, implies?, implies_proof?, property?}`. `statement` is reader-facing (`"$X$ is uncountable"`); `lean` a proposition in the parameters (`Uncountable X`, `𝔠 ≤ #X`); `implies` lists conditions this one implies, each checked in Lean by `implies_proof`, a term in a context where this condition is the hypothesis `h_<id>` (hyphens as underscores; default `inferInstance`); `property` (optional) the property literal the condition says of the family's space, when it is one (`countable`, `"~finite"` for "$X$ is infinite", `"~subsingleton"` for "$X$ has at least two points"), or the side condition of `conditions.yaml` it says, positively (`nonempty` for "$X$ is nonempty"): a family value under this condition alone that gives this literal (or establishes this side condition) merely restates the condition, and the site presents it so (see "The site" below) |
| `lean` | `null`, or `{binders, space, module?}`: `binders` the parameters as Lean binders (`"(X : Type u)"`, or `"(X : Type u) [TopologicalSpace X] [DiscreteTopology X]"` when the family is a class of spaces), `space` the space as a Lean type in them (`CofiniteTopology X`, or just `X`), `module` (optional) where the family's theory is, for "See it in Lean". The parameters are the names of the explicit binders |
| `references`, `forms` | as for a space (`forms.subject`: "a cofinite topology") |

Body: the definition, then a description of the family as a whole (what all its spaces share, and
how the parameters decide the rest).

### Family values: `families/<id>/values/<slug>.md`

A value that holds for **every** parameter satisfying the conditions `when`. Fields: `property` (a
property id) and `value` (`true`/`false`), or `condition` (a side condition of `conditions.yaml`,
such as `nonempty`) with `value: true`; `when` (condition ids of the family; absent: every
parameter); `status`, `lean`, `lean_proof`, `sources`, `references` as for a value. With status
`lean` the declaration proves the value at the family's space for every parameter satisfying
`when`: the fixed verifier states `example <binders> <when> : P (space) := <proof>`, each
condition bound by name, `[h_<id> : C]` if it is a class applied to parameters and `(h_<id> : C)`
otherwise (the verifier takes a condition of the form `Name param ...` for a class; write a
predicate of that form that is not a class in parentheses, as `(Order.IsSuccLimit α)`); a named declaration is applied to the explicit (non-class) conditions in order, as an
implication is, and a `lean_proof` may use the names (`⟨CofiniteTopology.joined h_continuum⟩`).
Body: the proof, in terms of the parameters.

### Family results: `families/<id>/results/<slug>.md`

As a result about a space (`name`, `status`, `lean`, `axioms`, `order`, `sources`, `references`;
body with `## Statement` and `## Proof`), plus `when`: the conditions it assumes. The statement
says them ("Let $X$ be infinite. …") and must say exactly what the Lean declaration says, which is
quantified over the parameters. Shown in the family page's Results section (anchor `r-<id>`); never
used by the derivation; cited from prose by a link to the file.

### Members: `spaces/<id>/index.md` with `family`

A member is a space (it is used everywhere a space id is: slices' base and conditional spaces,
links, cross-ids, problems' cells, the Lean check) with these extra fields:

| field | |
|---|---|
| `family` | the family's id |
| `hypothesis` | required: a list of the family's conditions (`[]` for none) under which the **whole row** holds: the row is a claim about every parameter satisfying it |
| `witness` | a Lean term for each parameter (`{X: ℕ}`); the member's Lean type is the family's `space` at the witness (so a member gives no `lean.type`; `lean` may only give `{module}`, where the witness's own Lean is) |
| `witness_proofs` | optional: a Lean term proving that the witness satisfies a condition of the hypothesis (default `inferInstance`) |
| `example` | required: the witness in words, a noun phrase for a reader that may carry TeX (`"the natural numbers $\\mathbb{N}$"`), shown as the member's example |
| `hypothesis_phrase` | optional: the hypothesis in words for a reader (`"$X$ is countably infinite"` for `[countable, infinite]`), shown wherever the member's condition is (its column and section on the family page, `remaining`) and for a family value whose `when` is exactly the member's hypothesis ("Not path connected when $X$ is countably infinite"); it is prose. Without it the conditions' statements are joined with "and". The Lean-checked hypothesis is always the list `hypothesis` |
| `example_name` | optional: the example space's name, a short noun phrase with its article, usable mid-sentence (`"the two-point discrete space"`, `"the discrete space $\\mathbb{N}$"`); it is prose. A space built from a member is built from its example, so the site names the member by it wherever the member is an **argument of a construction** (a space's construction line, the spaces list, a study's sums and products, a reason or derivation that names the argument: "because the two-point discrete space is R₀"), linked to the member's section; in a formula without its article and with a capital initial ("Two-point discrete space × …"). It also heads the member's column of the members table. Without it the member is named by its `forms.subject` (or name). It stands in for `forms.subject`, which an argument space otherwise needs |
| `order` | optional integer: the member's position among its family's members. Members are listed by it wherever they are listed together (the family page's columns and sections, the grid, the spaces list, `Content.members`), those without one after, by name; two members of a family may not share one. Set it so that smaller parameters come first |

`construction` must be `base`. Its name and body describe the member. **Names a member by what its
row covers**, not by its example: "Cofinite topology on a countably infinite set", "Indiscrete space
with at least two points", "Uncountable discrete space"; the familiar example's name goes in
`aliases` (so that search finds it) and the example itself in `example`. `forms.subject` follows the
name ("the cofinite topology on a countably infinite set"). Prose elsewhere may still link a specific
space of the row by its own name ("the [two-point indiscrete space](…)"), which is one of the spaces the
row stands for. The body: a definition (which spaces it stands for, and its example) and a description.

**What a member's row means, and the two forms of a value.** The member *inherits* every family
value whose `when` its hypothesis implies (through the conditions' `implies`, Lean-checked):
`content.inherited_values` (and `inherited_conditions` for side conditions). An inherited value is
asserted for the member's row exactly as a value file is (its `Derivation` is asserted and records
the family value, `family: <family>/<id>`); everything else in the row follows by the theorems,
which hold of every space, so a value that rests only on inherited values and on side conditions the
family establishes holds **for every parameter satisfying the hypothesis**. A member may also have
value files of its own (`spaces/<id>/<property>.md`, and `conditions` and results of its own): those
are proved **for the witness only**, and so is every value resting on one. `content.witness_only`
computes which values of a member's row are shown for the witness only; the grid's cells carry it
(`Cell.witness_only`; `witness_only: true` in `grid --format json`, counted in the totals), and the
site marks them ("shown for this example only"). A member's own value file for a property its family
already gives is an error, and so is a member to which two family values for the same property (or
condition) apply: make their conditions exclusive.

**Partial profiles** are allowed for each member. A member's row
may be partial, using inherited values and values of its own; missing values need no file.

**The Lean check.** For each family: the space is a topological space in the parameters; each
implication between conditions; each Lean-verified value under its conditions; each result's
declaration exists and uses only the standard axioms. For each member: the witness satisfies the
family's instance binders and each condition of its hypothesis (by `witness_proofs` or instance
search); and **each inherited value holds for every parameter satisfying the member's hypothesis**,
stated under the hypothesis and proved by deriving the value's conditions from it through the
implications (`have h_<id> : C := <implies_proof>`) and applying the value's proof. A member's own
values are checked at its Lean type, as any space's.

**Sources.** A member carries its own cross-ids, and source comparison, the pinned differences and the
book–π-Base crosswalk treat it as any space. Since its row holds for every parameter satisfying its
hypothesis, it lists **every** π-Base space that satisfies the hypothesis (the uncountable discrete space
covers π-Base's discrete topologies on sets of size continuum and $2^{\mathfrak{c}}$), each compared with the
row; add an id only after checking the space identification and every known comparable property (`remaining --pibase S…` shows it),
or pin and explain the difference. The same holds for a space **built from** a member: its row rests
only on the member's row, so it stands for the construction over every space the member stands for, and its
cross-ids may name any of them (the odd–even row, ℕ times the two-point indiscrete space, also carries the
deleted integer topology, ℤ times an indiscrete interval).

**The site.** One page per family (`families/<id>.html`), in this order: the definition and
description; the family's results (`r-<id>`; their "Used in" lines leave out the description just
above); the members' rows side by side (each column headed by a short label, the member's
`example_name` or else its `example`, with its full name and condition as the header's `title`;
properties where they differ marked); the family's values with their proofs (`v-<id>`), under two
subheadings, "For every space of the family" and "Under conditions", each headed by what it states from the property's forms ("Not Hausdorff
when $X$ is infinite"; the conditions in a member's `hypothesis_phrase` where the value's `when` is
exactly that member's hypothesis). A value that **restates its condition** (its `when` is one condition
whose `property` is the value's literal or side condition, as "countable when $X$ is countable") is
headed by what it states alone ("Countable") and introduced as "The condition that $X$ is countable says
exactly that the space is countable", never as the circular "Countable when $X$ is countable". A page
opens, after its description, with a list of its sections ("On this page"). The page's legends say that values
are proved once for the family, under the conditions stated, and inherited by each member its condition
gives. Then a section per member (`m-<member>`), leading with what is specific to
it: the condition it stands for, its example, and how it differs from each other member ("Unlike …,
it is second countable and separable"), then its table of properties with reasons, its description,
facts, results and proofs (every id prefixed: `m-<member>-p-<property>`). Its "Spaces most like this
one" leaves out the other members, compared above. Members have no page of their
own: every link to a member, or to one of its values or results, goes to its section of the family
page. The grid shows a heading row for each family above its members, the spaces list lists the
family once with its members beneath (each with its example), and search finds both (a member as
"Space, in the family …"). A publishing build lists a family when
it lists one of its members, and shows only its Lean-verified values and results.

### Adding a family or a member

A new family and its members are prepared outside `content/` like any new space ("Adding a space"
below): `uv run tools/new_space.py <family-id> --new-family --name "…" [--parameters "a set $X$"]`
writes `staging/families/<family-id>/index.md` and creates a starter module in
`Wip/` if one does not exist. `uv run tools/new_space.py <id> --family <family-id> --hypothesis c,d --witness X=ℕ --example "…" [--pibase
S…] [--book N]` writes a member (of a family in `content/` or staged). `--check` on a member checks it
together with its staged family, and `--promote` moves both into `content/` (a family never joins
without a member). Before adding a member for a source space, check whether an existing member's
hypothesis already covers it: `remaining --pibase S…` flags a source space that the crosswalk lists
among the instances of a book example one of our members stands for (and the hint stays for every such
instance no row lists); if the space satisfies that member's hypothesis and the comparison agrees, add
its id to the member's `cross_ids.pi-base` list: it is then imported (`remaining --all` no longer lists
it) and compared with the row. The steps:

1. Write `families/<id>/index.md`: the parameters, the conditions on them that the members' rows
   need (with `implies` where one implies another), the Lean `binders` and `space` (a type former
   such as Mathlib's `CofiniteTopology X`, or a class of spaces as `[DiscreteTopology X]` binders
   with `space: X`), the definition and description.
2. State in Lean, quantified over the parameters, what holds for the whole family or under a
   condition (under `lean/TopologyByExample/Theorems/` for a family's general theory). Record each
   value the rows need as `values/<slug>.md` with its `when`, and each result of interest as
   `results/<slug>.md`. Prefer the weakest conditions the proof needs, so that more members inherit.
3. For each distinct row wanted, add a member `spaces/<id>/index.md` with `family`, the
   `hypothesis` (the conditions under which its whole row holds; check that every value it needs is
   given by a family value its hypothesis implies), the `witness` (and `witness_proofs` where
   instance search cannot prove a condition at the witness), cross-ids and a description. Only what
   is genuinely about the witness goes in the member's own value files (marked on the site as shown
   for the example only).
4. Check each member's recorded profile (`content check`), build the library and run the catalogue test.

## Partial space profiles

Adding a space or a main property does not require completing the whole space × property
grid. Missing cells need no placeholder file or open-problem entry. Prioritize the 28
properties of the active study; its witness certificates still prove every coordinate
claimed by each witness. `content check` verifies recorded claims and their consistency,
without requiring full profiles. Publishing shows only Lean-backed known values and marks
other cells currently unknown. Strict study publication checks the study's properties,
not unrelated columns.

`content grid` shows every cell: value, derivation, status, and what the sources say (π-Base's
asserted or deduced value for each π-Base space the row covers, under the key `pi-base#S000003`, negated
for a negated property cross-id; the book's merged chart value for each example number, under
`steen-seebach-2e#3`, compared with our value and those of the property's `book_bundles`). A flag names
the source space that disagrees ("pi-base#S000219 says false, we say true"). **A book dash** (the book marks the property inapplicable to the space)
is read as false, by the rule that a property that only makes sense for a subclass of spaces is false
outside it: it is flagged only where we say true. This is a rule of comparison only: the book layer
keeps its dashes as printed. Those source values are derived from `data/` at check
time, never copied here. A cell where a source contradicts a known value is flagged; a source claim where our
value is unknown remains visible as provenance but is not a disagreement; flagged cells, and the slice differences from π-Base, must equal the
pinned list in `data/crosswalks/content--sources/differences.yaml` (each with a note).

## Adding a space

Many agents prepare spaces in parallel, so a space is written **outside `content/`** until it is
ready for integration, in `staging/spaces/<id>/` (at the repository root, tracked by git, laid out exactly like
`content/spaces/<id>/`). The loader, `content check`, the site and the catalogue check never
read `staging/`, so the shared check passes while spaces are half-written, and a parcel can commit
its progress at any time. From start to finish:

1. **Worklist.** `uv run python -m topology_by_example.remaining --pibase S000063` (or `--book N`,
   or `--construction "product(a, b)"` for a space built from ours) prints what the sources predict
   for each main property (π-Base's value with its derivation, the book's mark), where they disagree,
   a suggested set of values to assert (greedy: from these our theorems derive every other predicted
   value), the cells no other predicted value gives under our theorems ("necessarily direct"), and
   among those the **theory gaps**: values π-Base derives that our theorems cannot, with the π-Base
   theorems it uses. Source values are predictions to verify, never facts: prove each value, or find
   the source wrong (and pin the difference, below). A missing general theorem is better added as a
   theorem than worked around with a direct value on many spaces (`--gaps` ranks them). A source space
   that is an instance of one of our families is flagged as such: it may be a member's row already, or
   a new member ("Adding a family or a member").
2. **Scaffold.** `uv run tools/new_space.py <id> --name "…" --pibase S… [--book N] [--lean-type "…"]
   [--construction "op(a, b)"]` writes `staging/spaces/<id>/index.md` (name, cross-ids, the book
   number filled in from the π-Base id or the other way through the crosswalk, construction, Lean
   type and module, a description marked `TODO-NEW-SPACE` to write; the tool prints what it filled in
   and why: check each is the same space, and give `--book N`, or `--book ''` for none, to override).
   The tool creates a starter module in `Wip/` if it is missing. Follow `AGENTS.md`
   for the header and disclosure. The references the
   cross-ids imply are added on the site; add only others.
3. **Write.** The definition and description (to `STYLE.md`), one value file per value to assert
   (prefer the suggested set; record facts of secondary properties where they factor the proofs),
   results, and the Lean under `Wip/`. `uv run python -m topology_by_example.remaining <id>` reports on
   the staged space (it loads `staging/` on top of `content/`) as it fills in.
4. **Check.** `uv run tools/new_space.py <id> --check` runs the full `content check` on a copy of
   `content/` with the space added and lists the space's problems, its currently unknown cells
   (informational, not blockers), any placeholder left, and its source differences to pin. A space built from staged spaces is checked with them
   (recursively) added too, their own problems listed as not about this space; promote them first.
   General theory written for the same batch is staged in `staging/theory/<parcel>/` (`properties/<id>.md`,
   `theorems/<id>.md`, `operators/<id>.md` and `axioms/<id>.md` laid out as here, and optionally a `conditions.yaml` holding
   only the entries to add to `conditions.yaml`): `--check` and `remaining` add every parcel to the copy too
   (problems in those records are listed as not about this space), and `--promote` warns when the space's
   main cells use a staged theorem, or its construction a staged operator, which the integrator must then
   promote with it (an operator first).
5. **Promote.** `uv run tools/new_space.py <id> --promote` repeats the check and, if the space is
   valid and its prose placeholders are resolved, apart from differences to pin, moves it into `content/spaces/<id>/` with `git mv`.
   Then the integrator (serially, since these files are shared): moves the Lean file out of `Wip/`
   and names its module in the space's `lean.module` (`content check` reports a `lean.module` of ours that is
   under `Wip/` or names no file; `--check` lists it as a step for the integrator), `lean/TopologyByExample.lean` and
   `lean/README.md`; builds the library and runs the catalogue test; pins the space's
   source differences in `data/crosswalks/content--sources/differences.yaml` with notes; runs
   `content check`.

`uv run python -m topology_by_example.remaining --all` is the phase's progress report: every content
and staged space with what remains, then every source space not yet imported with its predicted
cells, suggested assertions, necessarily direct cells and theory gaps. `--gaps [--properties
p,q,P000022]` ranks, over all source spaces, the π-Base theorems in our vocabulary (our properties'
π-Base ids, and any π-Base properties named) by how many necessarily direct cells each would make
derivable, lists the π-Base theorems outside it that π-Base's deductions use, and the implications
between single main properties that π-Base proves and ours do not give (π-Base may bundle
definitions differently: check each).

## Operators: `operators/<id>.md`

`name`; `arity`; `lean`: the Lean construction as a template in `{arg1}`, `{arg2}`, ...
(e.g. `"{arg1} ⊕ {arg2}"`), or null; optional `notation`, the construction as TeX in the same
placeholders (`'{arg1}^{\mathbb{N}}'`); optional `phrase`, the construction in words, a noun phrase
with a lower-case initial naming every argument (`"the product of {arg1} and {arg2}"`; default "the
<name> of {arg1} and {arg2}"), which a built space's page and the lists use ("The countable power of
the two-point discrete space"; the words between the article and "of" link to the operator's page);
optional `stub: true` for a placeholder; optional `exchange` (arity 2, for a construction that does not
depend on the order of its arguments): a Lean term proving `Nonempty (F X Y ≃ₜ F Y X)`, which the
fixed verifier checks (`<id>/exchange`) and which the `exchange` of a transfer theorem uses.
Body: the definition.

## Theorems: `theorems/<id>.md`

Common fields: `name` (the statement in words), `kind`, `axioms` (list of axiom literals; empty or
absent = ZFC), `status`, `lean`, `lean_proof`, `cross_ids` (`pi-base`: list of `T000000` ids
whose chain proves it; `mathlib`: a declaration recorded in the Mathlib crosswalk), `sources`,
`conditions` (side conditions, below). Body: the statement and a prose proof.

A slice's implications should be the mathematically basic facts about its properties, not
whatever irredundant clause set a SAT projection produces. If the natural proof of a theorem goes
through a stronger or more elementary statement about the slice's properties, that statement is
the theorem and the other is a derived consequence (so "metrizable and Lindelöf ⇒ separable" is
the theorem, and "... ⇒ second countable" follows from it and "metrizable and separable ⇒ second
countable").

- `kind: implication`: `hypotheses` (non-empty list of literals `<property id>` or
  `~<property id>`) and `conclusion` (a literal, or `false`). Stated for an arbitrary space.
- `kind: general`: any other result: a criterion, a lemma, a classical theorem (Tychonoff's
  theorem, "continuous images of compact spaces are compact"). It has no structured statement:
  the body states it in a `## Statement` section (required) and proves it. Optional `concerns:
  {properties: [...], operators: [...], spaces: [...]}` names what it is about (cross-links on
  the site), and `axiom_implication: {hypothesis: <axiom literal>, conclusion: <axiom literal>}`
  marks a relation between axioms (see "Axioms"). With status `lean`, `lean` names the
  declaration that proves it (no `instance`, no `lean_proof`); the fixed verifier confirms that
  the declaration exists and depends only on the standard axioms (`assert_standard_axioms`), but
  it cannot compare the prose statement with the declaration's: **that the page states exactly
  what the Lean declaration says (no more, no less: the same hypotheses, the same direction) is
  the content checker's responsibility.** General theorems are never used by the derivation of
  rows; proofs on space and theorem pages cite them by link, and the theorem's page lists the places
  that do ("Where it is used"; omitted while nothing cites it). The pages of implications and
  transfer theorems list those citations too, after the uses the derivation makes of them.
- `kind: characterisation`: `hypotheses` (non-empty list of literals, as for an implication), optional
  `conditions` (condition ids) and `spaces` (one or more space ids). It states that **every space
  satisfying the hypotheses (and conditions) is homeomorphic to one of the listed spaces**: "a space
  with at most one point is the empty space or the one-point space". With status `lean`, `lean` names
  a declaration (no `instance`, no `lean_proof`) whose statement the fixed verifier confirms: for `X :
  Type u` with the hypotheses as binders (classes by instance search, others explicit, in order, then the
  conditions), `Nonempty (X ≃ₜ T₁) ∨ … ∨ Nonempty (X ≃ₜ Tₖ)` for the listed spaces' Lean types, the space
  argument named `X` (it is passed as `(X := X)`, so it may be explicit or implicit); and that it uses only
  the standard axioms. Every listed space needs a Lean type. See "Characterisations" below.
- `kind: transfer`: how a property of an operator's result relates to its arguments' properties.
  `operator`, and either the shorthand `rule` + `property`, or explicit `clauses`:
  - `rule: iff-all`: the result has the property iff every argument has it;
  - `rule: all-implies`: if every argument has it, so does the result;
  - `clauses`: a list of disjunctions of literals `[~]result.<property id>` or
    `[~]argN.<property id>`; the shorthands expand to these.

  `lean_universe: shared` keeps all input carriers of a transfer in the same Lean universe
  when generating conditional rules. Use this for proofs whose arguments share a universe
  parameter. By default conditional rules allow independent universes.

  `forward_lean` (optional; only with `rule: iff-all`, side conditions and `status: lean`) records
  that the forward direction, "if every argument has the property, so does the result", holds with
  no side condition: it names the Lean declaration that proves it, or `instance` when instance search
  does (a product of Hausdorff spaces is Hausdorff, while "if $X \times Y$ is Hausdorff then $X$ is"
  needs $Y$ nonempty). The fixed verifier proves that direction from it, without the conditions.
  The forward clause is then applied to every space, conditions or not (its status is the
  theorem's), and only the converse clauses need the conditions; the site's statement and reasons
  name the conditions only with the converse. Record it wherever such a declaration exists.

  `exchange: true` (optional; only with explicit `clauses` of an operator that has an `exchange`)
  says that the theorem also holds with its two arguments exchanged. Each clause
  is then used in both orders, each with its own side conditions, while `lean` proves only the stated one: the other follows from
  the operator's homeomorphism, so every property of the result must have a `lean_invariant`.
  State the exchanged form in the body too ("The same holds with the two factors exchanged").

  The site states a transfer theorem from its clauses, one sentence per clause ("If $X^*$ is first
  countable, then $X$ is first countable"), except that clauses amounting to an equivalence are
  stated as one: one clause "if $Q_1, \dots, Q_k$ (and $H'$), then the result is $P$", and for each
  $Q_i$ a clause "if $H$ and the result is $P$, then $Q_i$", with the same $H$ in each, read "the
  result is $P$ if and only if $Q_1$ and ... and $Q_k$" when $H$ and $H'$ are empty and otherwise
  "If $Q_1, \dots$ (and $H'$), then the result is $P$. Conversely, if $H$ and the result is $P$, then
  $Q_1$ and ... and $Q_k$." Either way the sentence says exactly what the clauses say.

### Characterisations

A characterisation is used by the derivation through the clauses it **induces**
(`content.induced_clauses`): for each property with a `lean_invariant` that is not among its
hypotheses, if every listed space has the same definite value of it, the clause "hypotheses (and
conditions) ⇒ that value" holds of every space, since such a space is homeomorphic to a listed space
and the property is invariant. The listed spaces' values are taken from their rows **derived without
any characterisation** (`space_row(..., induced=False)`), and a characterisation's clauses are never
applied to the spaces it lists, so there is no circularity. An induced clause is an implication whose
id is the characterisation's (a derivation through it cites the characterisation, and the site's
reason reads "because it has at most one point", or by contraposition "because it is not compact"); its
status is the weakest of the characterisation's and of the listed spaces' values it rests on. It is
used wherever the content's implications are: by `space_row` and `evaluate`, by the theory guard of the
slice check (which projects them with the other ZFC implications; they are never part of a slice's
basis, since a basis clause is a theorem of the content) and by `frontier`. A property without an
invariance lemma yields no induced clause. In choosing the derivation shown, an induced clause is a
last resort: at each status, values are first derived without induced clauses, and an induced clause
gives only the values that remain (see "Reasons").

The fixed verifier checks the characterisation, the invariance lemma and the
original values. Python derives the induced clauses from those premises.

The validator checks that the list is **sharp**: every listed space satisfies the hypotheses and has
the conditions established (from its row derived without characterisations); otherwise the list names
a space that the hypotheses exclude. As a cheap guard against listing a space twice, it also fails if
two listed spaces have the same value of every property and the same established side conditions;
this is a guard, not a proof that the listed spaces are pairwise non-homeomorphic (the empty space and
the one-point space differ only in being nonempty).

The site gives a characterisation a page in its own group of the theorems list ("Characterisations"),
stating it with links to the listed spaces and listing what it gives ("Consequences": the induced
clauses), and each listed space's page has a "Characterisations" section linking it.

### Side conditions

A theorem may carry hypotheses that are not properties, such as "$X$ is nonempty". They are
registered in `conditions.yaml` as `{id, forms, lean, implied_by?, implied_by_proof?}`: `forms` is the
reader-facing wording, with the keys of a property's (see "Grammatical forms"; `predicate: is
nonempty`), `lean` a Lean proposition in the space variable `X` (e.g. `Nonempty X`). `implied_by`
lists property literals each of which implies the condition for every space (for `nonempty`, the
negation of each property the empty space has: a space that is not compact is nonempty), and
`implied_by_proof` (required exactly when `implied_by` is non-empty) is a Lean term that the catalogue
verifier checks against `<literal> → <condition>` for an arbitrary space, once per literal, so the list
cannot be wrong. It is used only to word reasons (see "Reasons"), never by the derivation. A
theorem lists them in `conditions`: condition ids for an implication, `argN.<id>` or
`result.<id>` for a transfer theorem. The fixed verifier adds each as a hypothesis of the
theorem's Lean statement (an instance binder if it is a class, after the property hypotheses).

The derivation engine applies a theorem with conditions to a space **only if every condition is
established for it** (except the forward clause of a transfer theorem with `forward_lean`, which
needs none): recorded on the space (its `conditions` field, with a status and, for
`lean`, a Lean proof), or given by its construction (`content.established_conditions`). Only
`nonempty` passes through constructions, and only through two operators: a `product` is nonempty
when every factor is (status: the weakest of the factors'), a `sum` when some summand is (the
best summand's status); both are Lean instances (`Nonempty (X × Y)`, `Nonempty (X ⊕ Y)`). This
applies to spaces built by those operators and to witness expressions, nested ones included (a
product of products of nonempty spaces is nonempty). A space built by another operator (countable
power, one-point compactification, closed extension) records its conditions. Conditions are not
derived from property values (`implied_by` only words reasons). The derived value's status is the
weakest of the theorem's and the conditions'. Such a theorem is not a clause about every space, so it is never
part of a slice's implication basis and is left out of the projected theory that the slice check
compares with the basis (leaving it out can only weaken what the content entails, so the guard
stays sound).

## Axioms: `axioms/<id>.md`

Axioms beyond ZFC are first-class records, kept so that independence results stay under
control: the project does no forcing of its own, so every consistency claim is cited. **An axiom
gets a record only when a specific result on the site needs it**, and only if both of these
hold:

- its statement can be formalised in Lean: `lean` is the statement as a proposition (or a
  definition of our library under `lean/TopologyByExample/Axioms/`), checked to elaborate by the
  catalogue verifier. Consistency requires separate evidence.
- the literature proves its consistency relative to ZFC: `references` must include one with a
  `note` starting "consistency" citing a bibliography entry of kind `reference`, and, if the
  negation `~<id>` is used anywhere (a theorem's `axioms`, a space's `requires`, a value's
  `cases`, a problem's `axioms`, a slice's `conditional`), another with a note starting "consistency of the negation".
  So an independence claim always rests on two citations.

Fields: `name`, `abbreviation`, `negation` (optional: how the site writes the negation `~<id>`,
e.g. `'$\mathfrak{t} > \aleph_1$'` for `tower-number-aleph-one`, where ℵ₁ ≤ 𝔱 is a theorem on the site, or `CH fails`;
without it the site writes ¬ and the abbreviation; the body says where the wording comes from),
`consistency` (one line, in words), `lean`, `references`; the name, abbreviation, negation and
consistency sentence may carry inline TeX. Body:
the statement (style guide, "Axiom"). Results that depend on an axiom state it as a hypothesis in
Lean (`axiom statement → …`) and list it in `axioms`/`requires`/`cases` by id (`~<id>` is the
negation). Relations between axioms (one implies another) are general theorems with
`axiom_implication`, Lean-verified. The site shows each axiom with its Lean statement, its
consistency references, its relations and everything that uses it.

### Joint consistency: `consistency.yaml`

A result that assumes **more than one** axiom literal needs them to be jointly consistent with
ZFC. `consistency.yaml` lists such sets: `{axioms: [<literal>, ...] (at least two), references:
[...], note?}`. A set of literals is *covered* if it is empty; if it is a single literal whose
consistency its axiom record cites; if it is contained in a recorded set; or if every literal in
it follows, through Lean-verified axiom implications (and their contrapositives), from one
covered literal or recorded set (so the consistency of CH gives that of everything CH implies,
with no further citation). `content check` fails if a theorem's `axioms`, a space's `requires`,
a value's case, or the witness or refutation of a slice row (both sides of an independent row)
assumes an uncovered set. A problem's `axioms` list separate hypotheses of separate known
results and is not checked jointly.

**No completeness is aimed at here**, in contrast with the properties: we do not try to map which
axioms imply which or which sets are consistent. A relation or a joint-consistency record is
added only when a specific result needs it.

## Open problems: `problems/<id>.md`

Open problems met by the project, from the literature or arising here, and ones since solved.
They are not Lean results, so the site shows them in every build (a list page and a page each);
they are tackled where encountered, but solving them is not the aim.

| field | |
|---|---|
| `name` | display name |
| `origin` | `literature` (a problem posed in the literature, cited in `references`, required) or `here` (a question of our own, met in this work, e.g. a grid cell we could not settle) |
| `literature_search` | for `origin: here` only, optional: one sentence of reader-facing prose saying honestly what we know of the question in the literature; the default, shown when it is absent, is "We have not found this question in the literature, but we have not searched thoroughly." A page never claims that a question is new |
| `status` | `open`, `solved-here` or `solved-elsewhere` |
| `settled_by` | for a solved problem only (required then): what settles it, in a sentence |
| `axioms` | axiom literals under which conditional results are known (each needs its axiom record) |
| `studies` | the slices it affects (it may matter only when they are combined) |
| `properties` | the properties it concerns |
| `combinations` | the combinations it decides, each a list of property literals |
| `cells` | the grid cells it asks, each `{space: <space id>, property: <property id>}`; each must be the space's `value: unknown` file with `problem: <this id>` while the problem is open (see "Open cells and the problems that ask them") |
| `notes` | paths under `notes/` to working notes on attempts (they must exist) |
| `lean` | optional: the Lean results the page relies on, a list of `{declaration: <Lean name>, statement: <one sentence>}`; the statement is reader-facing prose (written like a body) saying exactly what the declaration proves; the site lists them under "Proved results" with "See it in Lean", and the catalogue test checks that each declaration exists and uses only the standard axioms |
| `references` | the literature |

Body: `## Statement` (required), then what is known (conditional results, with the axioms they
use) and why it matters here, in reader terms.

The site's list of open problems groups them by origin: "From the literature", then "Questions of
our own" (each of whose pages states its `literature_search` sentence). A problem page lists the
cells it asks ("Whether the … space is …"), linked to each cell on its space's page.

**Open combinations of a study.** An open problem with status `open` sets combinations aside in
every slice that its `studies` lists: each of its `combinations` whose properties are all the
slice's (a partial combination covers every row containing it) makes the rows that contain it
and that the slice's clauses and basic examples leave undecided `open` rather than
`unresolved` (see "Slices"). A combination not over a slice's properties has no effect there (it
may concern only the combination of several studies). The slice check fails if the problem is in
fact settled for the slice: a row with the combination is realised (by a sum of base spaces, by
one of the conditional spaces, or by any space of the content in ZFC), or the
slice's clauses rule the combination out (a row found independent settles only that row); then the record must be updated (status, `settled_by`).
The problem's `axioms` are where examples of its combinations are sought under extra axioms
(the slice's `conditional_spaces`). A solved problem sets nothing aside.

## Slices: `slices/<id>.md`

`name`; `properties` (ordered: a *row* is a string with one `1`/`0` per property in this order);
`base_spaces` (the base library); `top_space` (one of them, with the all-true row);
`order` (optional integer): the study's position on the site's front page and in the list of
studies (studies without one follow, by Lean module name, then id);
`in_progress` (optional, default false): the slice is work in progress, checked like any other
but **left out of publishing builds** of the site (its properties that no published slice or named property group lists
are then not columns of the published grid; its Lean-verified spaces and theorems may still
appear), included in `--drafts` builds, and not covered by `--strict` (which means "every
*published* slice is fully verified") and left out of the bounds snapshots; `lean_name` (optional): the Lean name of the slice's
hand-written module and namespace under `TopologyByExample.Slices` (default from the id, `s1` →
`S1`; the compactness study uses `S2`); `combine` (optional, `sum` or `product`, default `sum`;
below); `chains` (optional): chains of implications in the
slice's basis (below); `conditional_spaces` (optional): spaces that are not base spaces, searched
for examples of the slice's open combinations under the axioms of the problem that asks about
them (below); `lean`
(optional, absent or null until formalised): the Lean proof of the slice's algorithm, as
`{module: <Lean module>, correctness: <declaration>, completeness: <declaration>}`, all three
required. `correctness` must state that the Lean algorithm's outcome on every row is correct (for
some base library in `Type`), and `completeness` that, in every universe, a row is realised by a
space iff it satisfies the slice's clauses. Setting it needs the hand-written slice module
`lean/TopologyByExample/Slices/<LeanName>.lean`, which the catalogue test
checks against the content; that file imports `module` and checks both statements and that they
use only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`). For a slice with
open rows, the module must also define `openRows : List (Row n)` (the content's open rows, in
row order), and the statements are those of the algorithm with the open rows set aside
(`SliceData.solveExcept`): `correctness` that `(data.solveExcept openRows r).Correct data openRows
prop B r` for every row, and `completeness` that every row `r ∉ openRows` is realised iff it is
consistent (both checked with `r` passed by name, so it may be explicit or implicit). The `lean`
field may also name `count`, the theorem that `{r : Row n | ∃ X : TopCat.{u}, Realises prop X r}.ncard`
is the number of consistent rows (for a study with open rows: lies in `Set.Icc (N - k) N`, `N`
consistent rows of which `k` are open); the site links it. The status roll-up reports the field
under `algorithm`.

**Studies whose witnesses are products** (`combine: product`). Some properties fail for every
disjoint sum of nonempty spaces (connectedness), but hold of a product of two **nonempty** spaces
exactly when they hold of both factors. Such a study's realisable rows are still closed under AND,
so the same algorithm and check apply with the binary product in place of the sum: a witness is the
product of the basic examples above the row (the top row is still the designated top space, a
one-point space). The witnesses are evaluated through the content's `product` transfer theorems,
which carry the side conditions `arg1.nonempty`, `arg2.nonempty`; so **every base space of a
product study (the top space included) must be established as nonempty**, normally by recording
`conditions: [{condition: nonempty, status: ..., lean?: ...}]` on the space (the check fails and
names each one that is not), and the nonemptiness of the nested products follows from the
factors' (see "Side conditions"). Validation: the operator named by `combine` exists and is
binary, and a product study needs the condition `nonempty` in `conditions.yaml`. A product study
with open combinations (and so `conditional` or `conditional_spaces`) is not supported: the
validator and the slice check refuse it. The Lean side reads the same witness trees through the
product combinator: the slice's `correctness` theorem has the shape `(data.solve r).CorrectBy .prod
data prop B r` (checked by the catalogue test). The site names the operation from the
operator's record: "products of 2 basic examples", "binary products of them give the other …", the
formulas with ×, and the decide control writes its witnesses the same way.

```yaml
name: Connectedness
properties: [connected, path-connected, ..., t2]
base_spaces: [one-point-space, discrete-naturals, ...]
top_space: one-point-space
combine: product
lean_name: S6
```

`conditional` (optional): results of a study with open rows under axioms beyond ZFC, a list of
`{axioms: [<axiom literal>, ...], completeness: <declaration>, count?: <declaration>,
except?: {combinations: [[<property literal>, ...], ...], lean: <Lean list>}}`:

```yaml
conditional:
  - axioms: [tower-number-aleph-one]
    completeness: TopologyByExample.Slices.S3.exists_topCat_realises_iff_consistent_of_towerNumber
    count: TopologyByExample.Slices.S3.ncard_setOf_realisable_of_towerNumber
```

`completeness` states that, given the axioms' Lean statements as hypotheses (in order), every row
is realised (in every universe) iff it is consistent; `count`, that exactly the consistent rows are
realised. The fixed checker audits the named declarations for standard axioms.
The axioms must exist with Lean statements and be jointly consistent (see
"Joint consistency"), the slice gives `lean`; the slice check: the slice has open rows, and each
of them is realised under the axioms (and what Lean-verified axiom implications derive from them) by
a base or conditional space or a sum of them (`slices.conditional_witness`). The site states each
on the study page ("Assuming 𝔱 = ℵ₁, both open combinations occur, so exactly the 88 combinations
…") and lists the study on the axiom's page.

When the axioms settle only some of the open rows, the entry says which it leaves out with
`except`: `combinations`, partial assignments (each covers the open rows that contain it), and
`lean`, the Lean list (`List (Row n)`) of those rows that the completeness theorem names:

```yaml
conditional:
  - axioms: [tower-number-aleph-one]
    completeness: TopologyByExample.Slices.S5.exists_topCat_realises_iff_consistent_of_towerNumber
    count: TopologyByExample.Slices.S5.ncard_setOf_realisable_mem_of_towerNumber
    except:
      combinations: [[first-countable, separable, countably-compact, regular, ~normal, ~compact]]
      lean: TopologyByExample.Slices.S5.nonNormalOpenRows
```

`completeness` then states that, given the axioms, every row **not in that list** is realised iff
it is consistent (`∀ r, r ∉ L → (...)`); `count`, that the number of realised rows lies between the
number of consistent rows less the excepted ones and the number of consistent rows (`∈ Set.Icc`).
The fixed verifier also confirms that the Lean list holds exactly the content's excepted rows (as
a permutation). The slice check computes which open rows the base and conditional spaces realise
under the axioms; the excepted rows must be exactly the others: each `except` combination must
contain some open row, the exception must not be every open row, an open row left out must have no
witness under the axioms, and one not left out must have one. The site says which open
combinations occur and which remain open, naming a property that separates them when there is one
("Assuming 𝔱 = ℵ₁, the two normal open combinations occur; the other two remain open, so between
120 and 122 combinations occur"), and otherwise by number ("two of the four open combinations
occur; the other two remain open"). The status roll-up lists each conditional result with its
excepted rows and the range of the count (`conditional`). Body:
what the slice shows. Tables are derived, not stored.

### The basis: implications and chains

A slice's **clauses** (`slices.study_clauses`) are its single implications (every unconditional
implication all of whose properties are the slice's) and its **chains**. Some basic facts about
the slice's properties go through a property outside it: "first countable, countably compact and
not sequentially compact" is ruled out by first countable ⇒ Fréchet–Urysohn ⇒ sequential, then
sequential and countably compact ⇒ sequentially compact. The slice record lists such a chain
explicitly, as its theorem ids in the order a reader follows them:

```yaml
chains:
  - [first-countable-implies-frechet-urysohn, frechet-urysohn-implies-sequential,
     sequential-countably-compact-implies-sequentially-compact]
  - [t2-weakly-locally-compact-implies-regular, regular-t2-second-countable-implies-metrizable]
```

The tooling computes the chain's **resolvent** (`content.chain_resolvent`) by linear resolution:
each theorem after the first must clash with what the chain has ruled out so far on exactly one
property (the pivot), which is dropped. The validator fails on a chain of fewer than two
theorems, a repeated or unknown theorem, a theorem that is not an unconditional implication, a
step with no pivot or several, a resolvent mentioning a property outside the slice, and a chain
listed twice. A chain is a clause like any other: its key is its theorem ids joined by `--`, its
status the weakest of its theorems', its axioms the union of theirs (jointly consistent), and its
π-Base citations the union of theirs. Clauses are used wherever a slice's implications are: by
`decide` (a refutation names the clause's key; `Refuted.theorems` lists its theorems), by the
consistent rows, by the minimal impossible combinations the site shows (a chain's entry lists its
theorems in order), by the π-Base cross-check, by the redundancy note and by the theory guard
(which therefore accepts a slice whose chains supply the constraints through secondary
properties). Which chains to list is the author's choice: the natural argument, not whatever the
projection happens to give.

### The algorithm and its check

The slice algorithm `decide(slice, row)` returns one of:

- `refuted`: the smallest ZFC clause of the slice that the row violates: the one with the fewest
  literals (its hypotheses, plus its conclusion unless that is `false`; for a chain, those of its
  resolvent), ties broken by the alphabetically first key;
- `witness`: an expression; canonically the disjoint `sum` of the base spaces (other than the top
  space) whose rows lie above the row (for a study with `combine: product`, their `product`), or
  the top space for the all-true row;
- `independent`: a pair, a witness under one extension of ZFC (spaces with `requires`) and a
  refutation under another (clauses with `axioms`);
- `open`: none of these, and an open problem asks about a combination that the row contains (see
  "Open problems"); the result names the problem. The row is set aside: no claim either way;
- `unresolved`: none of these (the slice check fails).

The slice check mirrors the eventual Lean correctness theorem: every one of the 2^n rows gets a
result other than `unresolved`; a refutation really violates its clause; a witness evaluates,
through the transfer theorems and the base rows, to exactly the row; the consistent rows other
than the open ones are closed under AND, and the base rows are exactly their meet-irreducibles
plus the top row (redundant or missing base spaces are reported). For an open row it checks that
the problem is still open for the slice (see "Open problems"). It also cross-checks against
π-Base: the slice's clauses must be logically equivalent to π-Base's theory projected onto the
slice (`topology_by_example.enumerate`): the same consistent rows, and each of our clauses
entailed by the projection and each clause of the projection entailed by ours. The clause sets
need not be syntactically equal. Each clause's π-Base citations must refute what it forbids.

**What is known about an open row beyond ZFC** (`slices.conditional_results`): first, a sum of
base spaces that needs axioms (spaces with `requires`); failing that, for each axiom literal in
the `axioms` of the problem that asks about the row, a single base or conditional space whose row,
derived under that literal and everything Lean-verified axiom implications derive from it, is
exactly the row (conditional spaces first), or else the canonical sum of such spaces (so a witness
under 𝔱 = ℵ₁ is also found from CH ⇒ 𝔱 = ℵ₁); the weakest such literal is reported. For example:

```yaml
conditional_spaces: [franklin-rajagopalan-space, franklin-rajagopalan-power]
```

The status roll-up counts `open` rows and lists the problems that explain them
(`open_problems`). On the site, open rows are listed under their problem with what is known
beyond ZFC; `site build --strict` accepts a row that is open because a recorded open problem asks
about it, and fails only on rows not yet formalised (expected) or open with no problem to explain
them.

## The front page: `home.md`

`home.md` (optional) is the front page's own record: its body is the introduction, shown under the
site's title, and its front matter lists the **featured items**, "places to start", in order:

```yaml
featured:
  - link: spaces/sorgenfrey-plane/normal.md      # a page of the content, relative to content/
    title: Why the Sorgenfrey plane is not normal
    blurb: The points $(x, -x)$ with $x$ rational and ... # one sentence, exactly true of the page
```

- `link` is a path relative to `content/`, as in a body link: a record (`properties/<id>.md`,
  `theorems/`, `operators/`, `axioms/`, `slices/`, `problems/`), a space (`spaces/<id>/index.md`),
  one of its values (`spaces/<id>/<property>.md`, shown as that value's proof) or a result
  (`spaces/<id>/results/<id>.md`). It must exist, and no item may be listed twice
  (`validate_content`).
- `title` (the link text) and `blurb` are one-line strings, which may carry inline TeX and no
  links. Every featured item is a fact about the page it links to, so it lives here, never in a
  template.
- The body and every title and blurb are prose: the style guide applies (no "we" for the project, no Lean,
  no inline citations, no project vocabulary), and the body's links resolve like any body's.
- A **publishing build drops** an item whose page it does not show (not yet verified in Lean) and
  reports it with the other exclusions (`featured`); a link to a page that does not exist fails
  `content check` and the build.

The rest of the front page (counts, the ways in, the one-line summary of each study) is computed at
build time.

## Lean

After building the library, run `uv run python -m topology_by_example.catalogue`.
The [verification guide](../docs/verification.md) explains how original proof
expressions, declarations, axioms, families and decisions are checked.

### Sparse studies

A study with many properties can use an explicit sparse candidate cover and
verified witness recipes instead of a dense table or a meet-closed construction.
The record schema, recipe inputs, SAT projection and change-aware
verification commands are documented in
[`docs/agents/sparse-studies.md`](../docs/agents/sparse-studies.md).

```yaml
sparse:
  witnesses: certificates/study-id/witnesses.json
  allow_unresolved: true
  conditional_recipes:
    - recipe: some-space
      axioms: [some-axiom]
```

`witnesses` is required and relative to the content root. Both other keys are
optional. `allow_unresolved` must be a YAML boolean and defaults to `false`.
The default requires each unresolved candidate to have a researched question
before strict publication. An explicit `true` permits an incomplete published
study; remaining candidates stay unresolved and are not thereby classified as
open problems in the literature. It does not relax candidate coverage, source
freshness, signed witness profiles, proof-interface or axiom-consistency checks.
Draft `in_progress` and researched-open outcomes remain separate.

A sparse study may list conditional implication `chains` at the top level.
As in a dense study, their resolvents must use only study properties and
the joint assumptions must have recorded consistency evidence. These chains
allow conditional exclusions through intermediate properties. Unconditional
implications already participate in the SAT projection.

Conditional recipes record their assumptions explicitly and are re-evaluated;
their signs are not stored. Conditional examples, ZFC examples and independence
remain distinct. Additional coverage counts use unions of patterns, so overlapping
contexts do not inflate progress or the ZFC lower bound. The status report marks
whether its checked-resolution counts passed the current content checks.

The selected recipe inventory contains unconditional pattern and recipe pairs.
The candidate projection and counts are computed in memory. After changing
the inventory, run `uv run python -m topology_by_example.study_replay`.

## Cardinal functions

`cardinals.yaml` records direct computations. Each item is a five-element list
`[space, left, relation, right, declaration]`. For example,

```yaml
- [sorgenfrey-line, networkWeight, '=', c, TopologyByExample.Cardinals.sorgenfrey_networkWeight]
```

Here `size` is the actual cardinality and `card` is its maximum with ℵ₀.
The other functions use their identifiers in `TopologyByExample.Cardinals`.
Constants in `cardinals.CONSTANTS` include `aleph0`, `aleph1`, `alephOmega` (the first singular
cardinal), `alephOmegaSucc` (its successor), `tower` (the tower number),
`bounding` (the bounding number), `c` (the continuum)
and `power` (two to the continuum). Write each numeral as a quoted string.
The relations are `=`, `≤` and `<`. A family member denotes its chosen example.
Only use pseudocharacter with verified T₁. Give the fully qualified name of
a theorem proving the statement at the space's Lean type. For a conditional
space the theorem takes one explicit proof of each required literal, in
the sorted order of `space_requirements`, including inherited requirements.
The same arguments are used for binary consequences. Put its module under
`Cardinals/` or import it in the library index. For a new symbolic constant,
supply its expression in `catalogue.py` and its proven bounds in
`cardinals.py`. The catalogue verifier checks these bounds.

The catalogue test checks the cardinal declarations and comparison rules.
Run `uv run python -m topology_by_example.catalogue cardinals`. When a direct
proof supplies a binary property, its projection joins the ordinary grid.
Run the study replay to check affected constructions. Do not repeat values already implied
by the property profile and comparison rules. In particular, leave an unchecked
value absent. A serious unsuccessful attempt belongs in the open problems
catalogue, distinguishing a formalisation gap from a mathematical question.

For a finite space, `finite-cardinals.yaml` also records the five independent
inputs to its unfloored profile. Each item has the form
`[space, weight, density, Lindelöf degree, spread, extent, declaration]`.
These are nonnegative integers. The declaration proves
`Unfloored.Profile X n w d L s e` for the space's actual type and verified
size `n`. The remaining values follow from the finite-space theorems.
Python projects these profiles and includes pseudocharacter
only for T₁ examples. This table uses the same family representatives as the
ordinary cardinal computations.
