# The canonical layer (`content/`)

## Incomplete sparse-study publication

The optional real boolean `sparse.allow_unresolved` permits a published study to
retain candidates with no recorded resolution. It defaults to false and changes
only that missing-resolution diagnostic. It never exempts source freshness,
coverage, carrier/property bindings, complete recipe evaluation or explicit
conditional assumptions. Do not add open-problem records for unexplored candidates.

Each installed study keeps selected unconditional recipes in `witnesses.json`
and conditional choices in the slice record. The manifest is a derived cache.
Lean checks the implications and indexed constructions. Python verifies the
projection with an external SAT solver. See [sparse studies](sparse-studies.md).


Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this, with `content/README.md` (the full schema) and `content/STYLE.md` (prose), before editing `content/`.


Our own body of knowledge, citing the sources as evidence. Schema, statuses and rules:
`content/README.md` (read it before editing content). In short:

- **New spaces are prepared outside `content/`**, in `staging/spaces/<id>/` (tracked; never read by the loader,
  the check or the site), starting from `python -m topology_by_example.remaining` and `tools/new_space.py`, and
  promoted with `git mv` when ready for integration (`content/README.md`, "Adding a space"); so are new families
  (`staging/families/<id>/`) and members of families. `property-groups.yaml` groups the
  main properties that no study lists, for the grid and the properties index. `space-groups.yaml` names
  groups of spaces (`{id, name, spaces}`, in reading order, basics first; an entry is a space or a family, which
  stands for its members in `order`; a member is never listed alone, an entry at most once): they order and head the
  grid's rows and the spaces index, and spaces in no group follow under "Other spaces". Twenty-two groups at present.

- `properties/`, `spaces/<id>/index.md` + `spaces/<id>/<property>.md` (values we assert
  directly) + `spaces/<id>/results/<id>.md` (results about that one space, its own theory, whether or
  not any proof cites them: semantics as for a general theorem, shown in a Results section of the
  space's page with an anchor and no page of their own, cited by link from any proof, never used by
  the derivation), `families/<id>/` (parameterised families: `index.md` with the parameters, named
  conditions on them with Lean-checked implications, and the Lean `binders` and `space`;
  `values/<slug>.md`, a value for every parameter satisfying its `when` conditions; `results/`, as for a
  space). A **member** is a space with `family`, `hypothesis` (conditions under which its whole row
  holds), `witness` (Lean terms for the parameters; its Lean type is the family's space there) and `example`
  (the witness in words, for the reader), optionally `hypothesis_phrase` (the hypothesis in words, "$X$ is
  countably infinite", shown wherever its condition is), `example_name` (the example space's name
with its article, "the two-point discrete space"; the site names the member by it wherever it is an
argument of a construction, and it heads the member's column on the family page) and `order` (its position among the family's
  members wherever they are listed, the grid included; smaller parameters first); it
  inherits as asserted values every family value its hypothesis implies (`content.inherited_values`),
  its own value files hold for the witness only (`content.witness_only`, `Cell.witness_only`), and the
  catalogue verifier checks each family law, condition implication and witness hypothesis.
  Python applies the laws to derive inherited values. Members are used wherever space ids are (slices, links, cross-ids). A space's `cross_ids.pi-base`
  is one id or a list: a member lists every π-Base space its row covers (each compared with the row; add one only
  once the comparison agrees), and a π-Base id is on one space only; book example numbers may be on several. `operators/`, `theorems/` (`implication`, `transfer`, or `general`: a result stated in
  prose with the Lean declaration that proves it, cited by proofs but never used by the
  derivation. The catalogue verifier checks the declaration and its standard axioms. Reviewers
  compare the prose to its formal statement. or `characterisation`: every space satisfying its
  `hypotheses` is homeomorphic to one of its listed `spaces`; for each property with a homeomorphism-
  invariance lemma (`lean_invariant` on the property record, lemmas in
  `lean/TopologyByExample/Theorems/HomeomorphInvariance.lean`) on which the listed spaces agree, derived
  without characterisations, it induces the clause "hypotheses ⇒ that value", which the derivation, the
  slice theory guard and `frontier` use; an induced clause gives a shown derivation only where the content's own theorems give none at the same status; the
  validator checks the list is sharp (each listed space satisfies the hypotheses) and Python derives
  each induced clause from the verified characterisation, invariance lemma and space values. See content/README.md, "Characterisations"), `axioms/` (beyond ZFC), `slices/`,
  `problems/` (open problems: from the literature, or questions of our own, `origin: here`, with an honest
  `literature_search` sentence that never claims novelty), `conditions.yaml` (side conditions such as "$X$ is nonempty":
  a theorem with conditions applies to a space only where the space records them as established or
  its construction gives them, `nonempty` passing through products (every factor) and sums (some
  summand), and is never in a slice's basis; a transfer theorem with `rule: iff-all` and side conditions
  may name in `forward_lean` the declaration, or `instance`, proving its forward direction ("if every argument
  has P, so does the result") with no condition: that clause is then applied to every space, the generated
  check proves it without the conditions, and the site's statement and reasons name the conditions only with
  the converse. The 26 binary-product iff-all transfers carry `forward_lean: instance`, and
  `open-extension-second-category` names `OpenExtension.not_isMeagre_univ`) and `consistency.yaml` (jointly consistent sets of axiom literals). Markdown with YAML front matter; prose in our own words, never copied from the books
  (pi-Base text only with attribution; prefer writing fresh).
- **Prose** follows `content/STYLE.md`: mathematical exposition for a mathematician, with no
  project-internal framing (slices, base spaces, rows, "asserted"/"derived"), no inline citations
  and no reference from the informal mathematics to the Lean formalisations.
  Review vocabulary in context. A derived set or the base space of a bundle is ordinary mathematics. Citations go in
  each record's `references` (`{source, locator, note?}`, shown at the bottom of the page together
  with those implied by its cross-ids; `content_references.record_references`). *Counterexamples
  in Topology* is cited as `steen-seebach-2e`; the `steen-seebach` cross-id key names the book and
  holds second-edition ids.
- Every theorem and asserted value has `status` `claimed` (from sources, cited), `proved` (full
  prose proof in the body) or `lean` (Lean-verified; `lean` names the declaration or `instance`).
  Be honest: never mark `proved` without a complete proof.
- **Derived values need not be stored, and may be.** Rows are derived from asserted values,
  constructions (transfer theorems) and implications, with derivations; a derived value's status is
  the weakest status it depends on. A value that is also derivable may stay stored when it carries
  its own checked proof (a Lean declaration or `instance`): it is rechecked like any asserted value,
  and a contradiction with the theorems is an error (owner decision, 18 December 2026). What to
  avoid is prose that only restates an implication ("it is T₁ because it is Hausdorff") for every
  weaker property; leave such values to the derivation. Prefer the strongest natural negative fact.
- **Factoring:** a space's proof is a specific fact about the space plus general theorems; general
  arguments are theorems, never inlined in a value proof. **Secondary properties**
  (`role: secondary`: e.g. R₀, hereditarily Lindelöf, countable chain condition, being the order topology
  of a complete linear order) carry these intermediate facts: they are not columns of the grid or
  of any slice, unknown values need no fact entry, theorems may mention them anywhere, and a
  space's values of them are its *facts* (`content.facts`). One marked `counted: false` is used in
  values, theorems and derivations but left out of the global bounds (`content/README.md`); on
  22 December 2026 the owner dropped 39 properties this way, mostly names of particular classes of
  spaces and large cardinalities, and the bounds history was recomputed without them. A secondary property that a later
  slice needs is promoted to main. The slice check fails if the content's theorems, projected onto
  a slice's properties, imply anything the slice's implications do not.
- **Partial profiles are allowed** (owner decision, 2 December 2026). Adding a space or
  property does not require settling every other main-property cell. Prioritize the 28
  properties of the active study and record the useful facts that are actually proved.
  Missing cells are currently unknown and need neither a placeholder file nor an open
  problem. An optional `value: unknown` record may hold notes; it contributes nothing to
  derivations and cannot carry a verification status or Lean proof. A researched open
  question is distinct: add `problem: <id>` and a reciprocal entry in the problem's `cells`.
  Those records keep their literature-search and mathematical-content requirements.
  Publishing includes spaces with formal carriers and partial profiles, shows only
  Lean-backed known values, and labels other cells currently unknown. `--strict` checks
  each published study's actual properties and classifications, not unrelated columns.
  Existing `open_explained` and `open_unexplained` roll-up keys distinguish researched
  questions from other unknown cells; the latter are not claims of mathematical openness.
  A missing value is not a disagreement with a source's claim; actual contradictory
  known values still require pinned source differences.
- **Derivation preference:** where several derivations give a value, the one shown (and its short reason
  on the site) is chosen by status (a Lean-verified derivation if any), then one using no clause a characterisation
  induces wherever there is one, then depth (fewest steps back to
  directly proved values), then fewest premises about secondary properties in the last step, then fewest
  premises, then premises earliest in `content/property-order.yaml` (every main property, most basic
  first; a new main property must be added there), then theorem id (`content/README.md`, "Reasons"). Side conditions that another premise implies
  (`conditions.yaml` `implied_by`, Lean-checked) are left out of the short reason, and a side condition is
  named only when the clause applied needs it (none for a forward clause with `forward_lean`).
- Source values (pi-Base via cross-ids, the book via its example numbers and property ids) are shown per cell
  by `content grid`, derived from `data/` at check time and never copied into `content/`, one per source space the
  row covers (`pi-base#S…`, `steen-seebach-2e#N`; a flag names the one that disagrees). Comparison rules: a
  property's `pi-base: "~P…"` cross-id negates π-Base's value; `book_bundles: [t2]` makes the book's mark compare
  with our value *and* the bundled properties' (the crosswalks then record the conjunction); a book dash reads as
  false (a property of a subclass of spaces is false outside it), flagged only where we say true. The book layer
  itself is never changed. Every
  cell where a source disagrees, and every slice difference from pi-Base's projected theory, is
  pinned with a note in `data/crosswalks/content--sources/differences.yaml`; the check fails on
  any unpinned or stale entry.
- Slices: a slice's basis is its *clauses* (`slices.study_clauses`): the implications over its
  properties plus the **chains** its record lists (`chains:`, theorem ids in reading order, e.g.
  first countable ⇒ Fréchet–Urysohn ⇒ sequential, then sequential ∧ countably compact ⇒ sequentially
  compact; the resolvent is computed and validated by `content.chain_resolvent`; key = ids joined by
  `--`). `decide` returns the smallest violated clause or the combination of the base spaces above the
  row (by the slice's `combine`: `sum`, the default, or `product` for properties that no disjoint sum of
  nonempty spaces has but a product of nonempty spaces has exactly when both factors do, such as
  connectedness; every base space of a product study must be established nonempty, and a product study
  may not have open rows), or the independence pair, or `open` when an open problem listing the slice in `studies` asks about a combination the
  row contains; the slice check verifies all 2^n rows, the evaluation of every witness, that the
  rows other than the open ones are AND-closed with base rows exactly their meet-irreducibles, and
  that no open problem is in fact settled. Optional `conditional_spaces` are searched for examples
  of open rows under the problem's `axioms` (`slices.conditional_results`). A slice's optional `lean` field names the
  Lean module and its correctness, completeness and (optional) `count` theorems (shape and axioms checked by
  the catalogue test); its optional `conditional` list (`{axioms, completeness, count?, except?}`) names
  results under axioms beyond ZFC (checked with the axiom statements as hypotheses; the slice check requires
  every open row to occur under them, except those an `except: {combinations, lean}` leaves out: exactly the
  open rows with no witness under the axioms, the Lean list checked to be them, the completeness theorem
  stated outside it and the count as a range) and the site states them on the study page. An open problem's optional
  `lean` list (`{declaration, statement}`) names the Lean results its page relies on, each with a
  one-sentence statement (prose), shown with "See it in Lean"; an axiom's optional `negation` is how
  its negation is written (`𝔱 > ℵ₁`). `status` emits the JSON roll-up for the site's front page,
  including that field under `algorithm`. A slice may be `in_progress` (checked like any other, left
  out of publishing builds; no current study sets it), may give its Lean module name (`lean_name`, e.g. `S2`) and its position
  on the front page (`order`). A space's results may carry an `order` (their position on its page).
- When a property's `lean` expression is itself a negation (`second-category` is `¬ IsMeagre univ`), a false value
  needs a proof of the double negation, usually `lean_proof: "fun h => h <declaration>"`.
- Run `uv run python -m topology_by_example.catalogue` after the library build.
  [Verification](../verification.md) describes the proof and data checks.
