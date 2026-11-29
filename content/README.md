# The canonical layer

`content/` is our own body of knowledge: properties, spaces, operators on spaces, theorems,
axioms beyond ZFC and slices. Each item is a Markdown file with YAML front matter (structured
fields) and a Markdown + LaTeX body (prose, in our own words). The sources under
`data/sources/` (the two editions of *Counterexamples in Topology*, the π-Base snapshot) are
evidence cited by this layer, never truth: every value and theorem carries a **verification
status**, recorded separately from who else claims it, and Lean (against Mathlib) is the arbiter.

Tooling: `topology_by_example.content` (loader, validator, derivation, grid) and
`topology_by_example.slices` (the slice algorithm, its check, the status roll-up, the CLI:
`uv run python -m topology_by_example.content check|decide|table|status|grid|space`).

**Prose:** the bodies are mathematical exposition for a reader, written to
[`STYLE.md`](STYLE.md) (audience, page structure, links, typesetting). They never contain
project-internal framing (slices, base spaces, rows, "asserted"/"derived"), inline citations
(those go in `references`, shown at the bottom of every page) or talk about Lean or Mathlib (the
site links each page to its Lean proof). Reader-facing prose is written by a Sonnet pass and
checked for mathematical content by Opus; a prose rewrite never touches the front matter. The
prose lint (`topology_by_example.content_lint`, run by `content check` and the data tests)
enforces the forbidden categories; rare exemptions go in `lint-exemptions.yaml` with a reason.

Licence: the prose bodies are CC BY 4.0; the structured front matter is Apache-2.0 or CC BY 4.0
at your option (see `../LICENSING.md`).

## Ids and files

Every id is a kebab-case slug (`^[a-z0-9]+(-[a-z0-9]+)*$`), stable once published, and unique
across all kinds. The id is the file name (or, for a space, the directory name); it is not
repeated in the front matter. Unknown front-matter fields are errors.

```
properties/<id>.md
spaces/<id>/index.md          the space
spaces/<id>/<property-id>.md  a value we assert directly about the space (or an open question)
operators/<id>.md
theorems/<id>.md
axioms/<id>.md
slices/<id>.md
```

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
reference is for ("definition", "source of this proof"). **Only the second edition of
*Counterexamples in Topology* (`steen-seebach-2e`) is cited**: `steen-seebach` (the first edition)
is an error here and in `sources`. Example numbers are the same in both editions; definition
pages too, except two recorded in `data/sources/steen-seebach-2e/properties.yaml`.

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
| `cross_ids` | `steen-seebach`: book property id (either edition); `pi-base`: `P000000`; `mathlib`: the Mathlib declaration (must be recorded in the Mathlib crosswalk) |
| `lean` | the property as a Lean `Prop` in a space variable `X`, e.g. `FirstCountableTopology X`. Mathlib's definition is canonical where one exists, and must equal the Mathlib crosswalk's expression for the book id |

Body: the definition (with standard equivalent formulations), then, if needed, a
**Conventions** section on other names and other authors' variants of the definition, stated
as terminology, with the citations in `references`.

## Spaces: `spaces/<id>/index.md`

| field | |
|---|---|
| `name`, `aliases` | |
| `cross_ids` | `steen-seebach`: list of book example numbers; `pi-base`: `S000000` (checked against the book--π-Base crosswalk) |
| `construction` | `base`, or `{operator: <operator id>, args: [<space id>, ...]}` |
| `requires` | optional list of axiom literals (`ch`, `~ch`) the space's construction needs beyond ZFC |
| `lean` | `null` until formalised, else `{type: <Lean type with its topology instance>, module: <module>}` |

Body: a self-contained definition and a short description.

### Values: `spaces/<id>/<property-id>.md`

One file per value we **assert directly**:

| field | |
|---|---|
| `value` | `true`, `false`, `independent` or `unknown` |
| `cases` | for `independent` only: at least two `{axioms: [<axiom literal>, ...], value: true/false}`, with both values; consistency of the extensions is cited in `axioms/`, not formalised |
| `status`, `lean`, `lean_proof`, `sources` | as above (none of them for `unknown`) |

Body: the proof (complete when `proved`), or a sketch (where the claim comes from goes in
`sources` and `references`, not the prose).

**Derived values are never stored.** A space's full row is derived from its asserted values,
its construction (the operator's transfer theorems applied to its arguments' rows) and the
implications, by unit propagation; each derived value records the theorem and premises that give
it, and its status is the **weakest** status among everything it depends on (a value derived
through a `claimed` theorem is only `claimed`). Assert the minimal set of values from which the
row follows, preferring the strongest natural fact for a negative value. An asserted value that
contradicts the theorems is an error.

`value: unknown` records an **open question** deliberately: the body must say what is known and
what would settle it. It is an error if the theorems already derive the value.

## The grid rule

We maintain a core set of validated properties and spaces, and the space × property grid over
them must be complete: **adding a space means settling it on every property in `content/`;
adding a property means settling it on every space.** `content check` enforces it: every cell
must be determined (asserted or derived) or recorded as an explicit `unknown`. Every source value
is only a claim, so this applies to every cell, not just those the sources leave open.

`content grid` shows every cell: value, derivation, status, and what the sources say (π-Base's
asserted or deduced value through the cross-ids; each edition's merged chart value through the
book example numbers and property id). Those source values are derived from `data/` at check
time, never copied here. A cell where a source disagrees with us, or has a value where we have
`unknown`, is flagged; flagged cells, and the slice differences from π-Base, must equal the
pinned list in `data/crosswalks/content--sources/differences.yaml` (each with a note).

## Operators: `operators/<id>.md`

`name`; `arity`; `lean`: the Lean construction as a template in `{arg1}`, `{arg2}`, ...
(e.g. `"{arg1} ⊕ {arg2}"`), or null; optional `stub: true` for a placeholder. Body: the definition.

## Theorems: `theorems/<id>.md`

Common fields: `name` (the statement in words), `kind`, `axioms` (list of axiom literals; empty or
absent = ZFC), `status`, `lean`, `lean_proof`, `cross_ids` (`pi-base`: list of `T000000` ids
whose chain proves it; `mathlib`: a declaration recorded in the Mathlib crosswalk), `sources`.
Body: the statement and a prose proof.

A slice's implications should be the mathematically basic facts about its properties, not
whatever irredundant clause set a SAT projection produces. If the natural proof of a theorem goes
through a stronger or more elementary statement about the slice's properties, that statement is
the theorem and the other is a derived consequence (so "metrizable and Lindelöf ⇒ separable" is
the theorem, and "... ⇒ second countable" follows from it and "metrizable and separable ⇒ second
countable").

- `kind: implication`: `hypotheses` (non-empty list of literals `<property id>` or
  `~<property id>`) and `conclusion` (a literal, or `false`). Stated for an arbitrary space.
- `kind: transfer`: how a property of an operator's result relates to its arguments' properties.
  `operator`, and either the shorthand `rule` + `property`, or explicit `clauses`:
  - `rule: iff-all`: the result has the property iff every argument has it;
  - `rule: all-implies`: if every argument has it, so does the result;
  - `clauses`: a list of disjunctions of literals `[~]result.<property id>` or
    `[~]argN.<property id>`; the shorthands expand to these.

## Axioms: `axioms/<id>.md`

A registry of axioms beyond ZFC: `name`, `abbreviation`, `consistency` (the cited consistency
results). `axioms`/`requires`/`cases` refer to these by id; `~<id>` is the negation.

## Slices: `slices/<id>.md`

`name`; `properties` (ordered: a *row* is a string with one `1`/`0` per property in this order);
`base_spaces` (the base library); `top_space` (one of them, with the all-true row); `lean`
(optional, absent or null until formalised): the Lean proof of the slice's algorithm, as
`{module: <Lean module>, correctness: <declaration>, completeness: <declaration>}`, all three
required. `correctness` must state that the Lean algorithm's outcome on every row is correct (for
some base library in `Type`), and `completeness` that, in every universe, a row is realised by a
space iff it satisfies the slice's clauses. Setting it needs the hand-written slice module
`lean/TopologyByExample/Slices/<Id>.lean` (`s1` → `S1`), which the generated `SliceCheck.lean`
checks against the content; that file imports `module` and checks both statements and that they
use only Lean's standard axioms (`propext`, `Classical.choice`, `Quot.sound`). The status
roll-up reports it under `algorithm`. Body: what the slice shows. Tables are derived, not stored.

The slice algorithm `decide(slice, row)` returns one of:

- `refuted`: the smallest ZFC implication over the slice's properties that the row violates:
  the one with the fewest literals (its hypotheses, plus its conclusion unless that is `false`),
  ties broken by the alphabetically first theorem id;
- `witness`: an expression; canonically the disjoint `sum` of the base spaces (other than the top
  space) whose rows lie above the row, or the top space for the all-true row;
- `independent`: a pair, a witness under one extension of ZFC (spaces with `requires`) and a
  refutation under another (implications with `axioms`);
- `unresolved`: neither (the slice check fails).

The slice check mirrors the eventual Lean correctness theorem: every one of the 2^n rows gets a
result; a refutation really violates its theorem; a witness evaluates, through the transfer
theorems and the base rows, to exactly the row; the base rows are exactly the meet-irreducible
consistent rows plus the top row (redundant or missing base spaces are reported). It also
cross-checks against π-Base: the slice's implications must be logically equivalent to π-Base's
theory projected onto the slice (`topology_by_example.enumerate`): the same consistent rows, and
each of our implications entailed by the projection and each clause of the projection entailed by
our implications. The clause sets need not be syntactically equal. Each implication's π-Base
citations must refute what it forbids.

## Lean

`uv run tools/gen_content_check.py` writes `lean/TopologyByExample/Generated/ContentCheck.lean`,
which states every `lean`-status theorem and value from the content (property expressions
instantiated at the space's Lean type or the operator's construction) and proves it by the named
declaration or instance search; `lake build` checks it. Hand-written Lean that the content names
lives under `lean/TopologyByExample/{Operators,Spaces,Theorems}/` and is imported by the
generated file. The same command writes `lean/TopologyByExample/Generated/SliceCheck.lean`, which
checks each formalised slice's Lean data and algorithm against the content and the theorems its
`lean` field names (see "Slices").
