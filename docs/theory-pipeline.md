# Finding and replaying consequences

From the repository root with the pinned Lean library built, run

```sh
uv run tools/theory_pipeline.py update
```

Start with `work/theory/summary.md` locally, or download
the `theory-discovery` artifact from Checks. The summary ranks shared missing
facts and prints sufficient conditions that Lean has checked. For instance,
a single compact, separable, perfectly normal, locally connected T₀ space failing
local path connectedness would answer six catalogue questions. The generated
theorem proves the conjunction of their actual Lean statements under those
hypotheses. The existence of such a space is a separate question.

## Ask what would change

Run these queries after an update, or point `--output` at an extracted
`theory-discovery` artifact. Queries read the snapshot without modifying it.

```sh
uv run tools/theory_guide.py --problem TBE-OP-5013
uv run tools/theory_guide.py --answer '~TBE-OP-5003'
uv run tools/theory_guide.py --space half-disc --want weight-at-most-c
uv run tools/theory_guide.py --problem homeomorphism-groups/00000000001101001000000
uv run tools/theory_guide.py --rank conjectures --limit 3
uv run tools/theory_guide.py --rank hubs
uv run tools/theory_guide.py --rank obligations
uv run tools/theory_guide.py --forbid 'completely-normal,corson-compact,~hereditarily-paracompact'
uv run tools/theory_guide.py --witness 'compact,locally-connected,~locally-path-connected,perfectly-normal,separable,t0'
```

The sign always refers to the exact formal proposition. For an exact existence profile, a positive answer
introduces one witness satisfying every literal. A negative answer forbids
that conjunction on every carrier. A universal profile reverses these signs. A named
cell changes just that space. Questions without a property translation
can still participate through checked logical links. An undetermined property
on a known space yields `null`. The lookup includes existing replay
certificates where available. Use `prove` below to request a fresh proof.

The [engine](../src/topology_by_example/theory_engine.py) alternates these
operations until no answer changes. Implication, incompatibility and
exhaustive alternatives each give two signed edges. A path from an answer
to its own negation rules out that answer. Every other step either follows
an edge, uses a whole witness, reads a cell or refutes a conjunction.
The solver closes both signs under all supported clauses at once. A
strengthening of one witness cannot silently strengthen a different one.
This is a fixed point for these operations. It does not enumerate arbitrary
Lean proofs, fresh constructions, infinite chains or joint case splits
on unrelated questions.

For consistency questions these operations concern the object-level
statement in a single model. A negative answer in one model cannot
establish inconsistency. Conditional profiles are kept in a separate
index, labelled with their assumptions. They can veto a proposed ZFC
exclusion and flag an answer requiring care. They never supply an
unconditional witness. Conditional screening uses the sparse study recipes,
named space requirements and explicit value cases with recorded consistency.
It does not search all possible sets of axioms.

### Parameters and contexts

The default graph compares ZFC questions with ZFC questions and conditional
statements with conditional statements. A conditional statement retains its
antecedent. See `direct_links` for checked relations to settled questions too.
A link marked `model_only` relates the underlying propositions across contexts
or involves a consistency question.

For a calculation in a single model, run

```sh
uv run tools/theory_guide.py --model --problem TBE-OP-4813
uv run tools/theory_guide.py --model --rank conjectures
uv run tools/theory_guide.py --assuming ch --problem TBE-OP-0048
uv run tools/theory_guide.py --assuming '~ch' --problem TBE-OP-0048
```

An answer simulation starting from a Type C ID automatically selects
`--model`. Both signs refer to the proposition inside the model. Neither
sign is an instruction to assume a consistency or independence result.
Model answers, scores and witnesses remain local to the query. Model
rankings are exploratory. The update replays conjectures from the default
ranking only.

A projection from a statement universally quantified over parameters
admits the parameters of a counterexample. An existence requirement for
every parameter value can be specialised to one admissible value to obtain
a necessary condition. The current search tries 5 for natural numbers
and ℵ₀ for cardinals, checking the bounds in Lean. The `instance` field
records those choices. Transfers between two statements can instead
reuse all the same parameters, checking the exact dependent hypotheses.
The `requires` field identifies projections using an extra axiom.
For example, the projection from 0048 to an existence question requires
CH. A query with `--assuming ch` can also use the individually verified
recipe profiles labelled with CH. Queries admit one context at a time.
`ma-not-ch` and `bounding-equals-dominating` enable their respective
catalogue projections. Conditional recipes are activated only for an
exact CH or non-CH label.

### Reading a ranking

* `hubs` counts distinct further questions reachable from each sign along
  theorem links. Paths include intermediate answers. Mutual reachability
  is recorded under `equivalent_to`. A conditional witness discounts the
  direction that would rule it out. It remains available for inspection.
* `obligations` asks for one missing literal on one source. On a named
  space it asks for a fact. On an existential it asks for a strengthened
  witness. Each trial closes the strengthened profile before counting
  compatible targets. The `indirect` field lists the ones that required
  further deductions. A conditional counterexample on that named carrier
  disqualifies the proposed fact.
* `conjectures` proposes excluding a conjunction of up to three signed
  literals drawn from an unanswered catalogue profile. For instance, ruling
  out a completely normal Corson compactum failing hereditary paracompactness
  would imply that every completely normal Corson compactum is hereditarily
  paracompact. Each deletion from a proposed conjunction has a known witness,
  shown under `counterexamples_to_weaker`. The entire conjunction has none
  in the screened profiles. This test measures usefulness, without estimating
  the probability that a conjecture holds.

A consistent target G becomes impossible on adding the exclusion of C
exactly when the old theory with G entails every literal of C. This gives
the direct catalogue score without rerunning a full search per conjecture.
Candidates with identical target sets are grouped as alternatives. Their
other consequences may differ. Use `--forbid` for a full simulation with
study effects and changes to individual profiles. The same pattern can occur
both as a catalogue question and in a study. The counts are separate.
`proofs/Conjectures.lean` checks the implications from the proposed
obstructions to the corresponding signed catalogue answers. The obstruction
remains a hypothesis throughout.

### Which assumptions can we add?

For each ranked conjecture, `shared_hypotheses` lists signed properties
forced on **every direct application**, after removing consequences of
the forbidden conjunction itself. The intersection uses the closure of
each witness or counterexample description. A consequence reached by a
problem link may involve a different space and does not enter the
intersection. `explicit` counts appearances in the input profiles,
including projected profiles. `inferred` counts the remaining applications.

The first suggestion implies the most other shared properties together
with the original conjunction. Ties favour explicit occurrences and then
literal order. This is a heuristic for narrowing the statement. A strict
update tries to prove all the same applications with that one extra
assumption. Inspect `specialization.forbid`, `specialization.proofs` and
`specialization.applications_checked`. The check certifies implications
**from** the restricted conjecture. Its truth is still hypothetical.
Other suggestions and model-only rankings are SAT estimates.

To compare the first lead with a restriction of your choice, or test a
possible witness before formalising it, run

```sh
uv run tools/theory_guide.py --rank conjectures --limit 1 --restrict t2
uv run tools/theory_guide.py --rank conjectures --limit 1 --restrict t1 \
  --screen '~countable-homeomorphism-group,torsion-homeomorphism-group,uniquely-homogeneous,abelian-homeomorphism-group,admits-topological-group-structure,connected,locally-connected,separable,metrizable'
```

Both flags accept comma-separated signed properties. `lost_goals` lists
direct applications whose profiles no longer suffice. `lost_answers`
accounts for the signed links still reachable, and the class counts
collapse equivalent questions. This comparison holds the original routes
fixed. For a full hypothetical closure use `--forbid`.

`--screen` closes a single temporary profile in the selected context.
A counterexample must imply every forbidden literal. An opposite literal
excludes the example, and missing information leaves the test undecided.
On a hit the guide ranks additional single conditions that provably
conflict with the supplied profile, grouping choices with the same direct
applications under `add_one_of`. Each choice may still admit other
counterexamples. This test neither asserts that the example exists nor
adds it to the stored theory.

### Choosing several conjectures

```sh
uv run tools/theory_guide.py --rank portfolio --limit 5
uv run tools/theory_guide.py --rank portfolio --limit 2 --pool-limit 12 --details
uv run tools/theory_guide.py --rank portfolio --limit 3 --restrict t2 \
  --screen 'compact,~metrizable' --screen '~compact,metrizable'
```

The budget is **at most** `--limit` exclusions. The default pool includes
every ranked group generated by `conjectures` and every alternative in
each group. A group has one direct application set. Its rank is fixed
before screening. `--pool-limit` truncates this list of groups. A restriction
adds literals to each exclusion and retains only direct rows forcing all
of them. This searches specializations of the original pool, without mining
fresh patterns. Each `--screen` describes a separate hypothetical carrier.
The detailed report lists the candidates each carrier would refute, even
when several carriers threaten the same candidate. An undecided candidate
can still fail the joint consistency check.

Each lead contributes the direct signed answers and their checked graph
consequences. The objective counts the union of unresolved equivalence
classes. `marginal` lists classes first covered at that step,
`shared_with_earlier` lists the overlap and `unique` lists classes lost
if that lead is removed with the others fixed. The order describes the
search path. A shorter prefix can be suboptimal for a smaller budget.
Alternatives have the same restricted direct goals. Substituting one
requires another consistency check. `shared_hypotheses` suggests further
conditions that preserve the direct goals.

Branch and bound tries larger marginal gains first. The union of remaining
classes and the sum of the largest remaining gains both bound further
coverage. A search stops at 100,000 expanded nodes per attempt and reports
an upper bound including unexplored branches. A contradictory selection
and its supersets are excluded and the search repeats, failing explicitly
after 20 unsuccessful trials. The trial runs signed closure and tests the
conditional profiles and hypothetical examples separately against the
resulting clauses. Feasibility here only means no detected contradiction.
Optimality applies to this finite pool, context and scoring rule.

The update saves a five-lead portfolio and replays its direct applications,
including winners outside the displayed twelve. Use `--details` to inspect
`proofs`, dependencies, `routes`, `transfers` and `unchecked_answers`.
`applications_checked` on the portfolio requires at least one certified
route per signed answer. It never certifies the conjectures. Other budgets
and restrictions can reuse matching certificates within the same scan.
Single-model queries recompute the ranking without unconditional application
certificates. Conditional sources can veto unconditional conjectures but
supply no unconditional witnesses.

`additional_simulated_answers` records unscored consequences of full
closure. For named cells, `simulated_cell_support` gives one sufficient
subset of one-based selection positions when baseline SAT alone explains
the change. It tests the empty set and every singleton before reporting
a joint effect, then deletes redundant assumptions. This gives an
inclusion-minimal explanation within that SAT fragment. Other routes
may exist. None of these extra answers carries a replay claim.

### Partial statements and checked reductions

The update reads compiled catalogue bodies and elaborates the property
dictionary in the same environment. It compares expressions up to binder
names and universe levels for search only. Lean checks the actual theorem
before its use. Each certificate records a file, SHA-256 digest and declaration.
Rejected candidates are isolated by splitting the batch and are excluded from
the graph. See `transfers.json` for checked items, rejected applications,
per-question classifications and counts against the fixed audit cohort.
[The cohort](../notes/theory-cohort.txt) lists the numeric suffixes of
`guidance.coverage.opaque` at 3b59270d1 in inclusive ranges. It is used
only for measurement. The active search follows the current inventory.

A universal question can be represented by its counterexample. A witness
answers it negatively and a proof of exclusion answers it positively.
Predicates prefixed with `@` travel with that witness. A residual expression
prefixed with `$` stays intact within its original binding context.
For example, inspect `--problem TBE-OP-0755` to see the reduction to
0214, its proof dependencies and the unused countable tightness hypothesis.
Try `--answer '~TBE-OP-0214'` for the contrapositive.

The `reductions` index retains evidence about the underlying propositions
even across logical types. The extra links used for unconditional propagation
stay within the same non-consistency type. A proof of an implication between
the propositions alone does not turn consistency into truth. In particular
the count of IDs with checked evidence can exceed the drop in opaque IDs.

For a conjecture, `goals` lists direct applications, `answers` includes
signed transfers and `distinct_questions` counts equivalence classes.
Equivalent statements with opposite signs share a representative.
`if_proved_distinct` and `if_disproved_distinct` count other classes.
The complete paths remain available under the original IDs.

### Local vocabulary

[Definition bridges](../src/topology_by_example/problem_dictionary.py)
translate homogeneity, countable dense homogeneity, Dowker spaces, the
continuum size bound, Tychonoff spaces and metric continua. Each bridge
requires a proof of every projection and of the converse. For instance
the metric continuum definition keeps nontriviality alongside compactness,
preconnectedness, Hausdorff separation and metrizability.

[Construction probes](../src/topology_by_example/problem_constructions.py)
attach properties to explicit Lean expressions. Search for `@square/dowker`
on 0418, `@dense/tight` on 0162, or `@map/onto` on 3366 in `transfers.json`.
A countable domain implies second countability of the pointwise topology on
its continuous real-valued functions. A Lindelöf square implies a Lindelöf
factor via the continuous first projection. A continuous open surjection
remains a surjection on forgetting openness. Each step has a checked rule.
Countable cellularity can be expressed by the countable chain condition
and implies the continuum bound. The reverse inequality would require
additional information. These coordinates are local to the theory scan.

### Necessary conditions on a witness

The projection pass proves only one direction. An affirmative answer to
an existence problem (or a negative answer to a universal one) supplies
a space satisfying the projected conjunction. Ruling out the conjunction
settles the question in the opposite direction. An example with those
properties alone cannot settle the question. Accordingly, projections
participate in obstruction search but are excluded from witness matching
and the single-fact obligations list.

For a quantified topological group the operation and its compatibility proof
supply `admits-topological-group-structure` on the same space. The operation
is retained inside that witness. Facts referring to the chosen multiplication
cannot be projected as facts about an arbitrary compatible operation.
Inspect 0016 with `--problem` for a group example. The cohort count
`union` includes exact translations and transfers. The larger
`including_partial` also includes one-way projections, many of which
leave most of the work of the problem untouched.

### Extend the engine

The [query inventory](../src/topology_by_example/discovery.py) includes all
unconditionally available named spaces, proved existence profiles and
distinct recipes from the sparse study manifests. The index intersects
sets of carriers so every property is witnessed by the same space.
`engine.json.gz` contains the signed inputs. In `guidance.json`,
`coverage` distinguishes study questions, catalogue profiles, named cells,
link-only statements and unsupported opaque questions. `derived` gives the
first reason for each answer outside the input records. Research outputs
are separate from the published library.

To add a statement family, extend the exact recognizers in
[reconstruction.py](../src/topology_by_example/reconstruction.py) and test
the Lean application on its actual binder order. Direct proofs found in
the signature index are rechecked against the proposition even when credit
has no current record. A disproof of existence in `Type` yields a rule
restricted to that universe. Do not strengthen it to every universe.

To publish more links, extend the shape comparisons in
[problem_implications.py](../tools/problem_implications.py) or the
single-carrier proofs. After a strict update run
`uv run tools/gen_problem_links.py`, review the generated
[Links module](../lean/TopologyByExample/OpenProblems/Links.lean), build
and lint Lean, then update again. The site indexes theorem statements
directly and checks the names and signs against the catalogue. It links
each step to the Lean theorem. No local discovery cache is needed for Pages.

## Request a proof

```sh
uv run tools/theory_pipeline.py prove --from dyadic,radial --want metrizable
uv run tools/theory_pipeline.py prove --solution TBE-OP-5490 --want '~connected'
uv run tools/theory_pipeline.py prove --recipe appert-space --want '~abelian-homeomorphism-group'
uv run tools/theory_pipeline.py prove --recipe 'sum(real-line,real-line)' --want separable
```

Both lists of properties accept comma-separated IDs. Prefix a negative literal
with `~`. The first mode gives an implication on an arbitrary carrier. The
second opens one proved existential and repackages the same carrier. The third
and fourth evaluate an actual space or construction and prove both its profile
and existence. Only recipes accept explicit set-theoretic hypotheses, one
`--assume` per axiom. The proof keeps those hypotheses as binders.

The latest requested proof lives under `work/theory/request/proofs/`.
Use `--output DIR` on either command for an independent workspace. For example,
to recheck a generated file run

```sh
(cd lean && lake env lean -DwarningAsError=true ../work/theory/proofs/Consequences.lean)
```

## Using maps and cardinal inequalities

These examples use the same proof search as the automatic scan.

```sh
uv run tools/theory_pipeline.py prove --from t2,cardinality-less-than-c --want totally-path-disconnected
uv run tools/theory_pipeline.py prove --from functionally-hausdorff,cardinality-less-than-c --want totally-disconnected
uv run tools/theory_pipeline.py prove --from first-countable,cardinality-at-most-c --want weight-at-most-c
uv run tools/theory_pipeline.py prove --from hereditarily-separable --want countable-extent
```

In the first example a path between distinct points would supply a closed
embedding of the unit interval. In the second, a nontrivial connected subset
would supply a continuous surjection onto the interval. The same cardinal
obstruction works in opposite directions. The maps are proved in
[MapConsequences](../lean/TopologyByExample/Theorems/MapConsequences.lean).
For a large closed discrete subset the generator opens the existential and
uses its subtype as the domain. Its cardinal bound and its discrete topology
stay attached to that witness.

The cardinal search follows inequalities through intermediate invariants
without requiring a property ID at each step. It keeps the separation
hypotheses along a path. For a given start and end it discards paths whose
hypotheses include every hypothesis of a path already found. It also
specializes bounds by maxima, powers of two and iterated powers of two at
ℵ₀ and the continuum where the conclusion has a property ID. For example,
the third query uses `weight_le_max_card_character`. The fourth follows
extent ≤ spread ≤ hereditary density and converts the resulting bound
using [the countable extent equivalence](../lean/TopologyByExample/Cardinals/CountableExtent.lean).

The recognized theorem shapes are deliberately limited. An unfamiliar
binder requires an explicit adapter. For a new map, register the witness,
the fixed endpoint facts and the transport law in
[relational.py](../src/topology_by_example/relational.py). A map obtained
only for nonempty targets needs an empty-case proof for each conclusion.

## Reading an update

* `rules.json` lists candidate rules, proof templates, imports, earlier SAT
  entailment, skipped signatures and checked facts about named spaces. The
  latter come from exact matches to generated catalogue propositions, with
  the sign determined by a proof or disproof. Independence, unspecified
  directions and missing assumptions cannot seed unconditional deductions.
  The `answers` field records checked answers found outside the credits ledger.
* `report.json` separates `impact` relative to the current canonical theory
  from `since_last` relative to the previous successful scan in this workspace.
  `excluded` lists inconsistent assignments, `matches` lists single carriers
  meeting full profiles and `cell_matches` records deductions about particular
  spaces. A sparse goal includes its ambient hypotheses and every bit of an
  unwitnessed candidate. Some have separate conditional treatments.
  Catalogue profiles in `FrontierMined` and `CompactProfiles` are read
  from their own modules. A catalogue profile and the same pattern in a
  study can therefore appear as two goals. A sufficient condition for a
  consistency question does not establish consistency.
* `proofs` and `named_proofs` in the report point to files, declaration names
  and SHA-256 digests. A shared exclusion theorem suffices whenever the
  forbidden assignment is a subset of the goal. Each existential profile
  asserts its conclusions together on one witness. The `unreconstructed`
  section lists leads beyond the proof search. Check for diagnostics and a
  non-null certificate before relying on any individual result.
* In `report.json`, `obligations` and the SQLite table below give the direct
  one-fact gaps. The guide filters and closes these before ranking them. Two existential sources may
  denote different spaces even if their known properties agree. A missing
  property can be false. For an existential source, the proposed strengthening
  asks whether *some* witness also has the extra property.
* `add_solution` gives arguments for `tools/gen_study_bundles.py --add-solution`
  when the canonical rules alone support the proof. See the
  [study guide](agents/sparse-studies.md) for regeneration and verification.
  Discovery never writes to the publication layer, creates solution records
  or changes a study by itself.

For example, this query finds obligations shared by a study and the catalogue.

```sh
sqlite3 work/theory/state.sqlite <<'SQL'
SELECT source, property, sign, count(*) AS targets, group_concat(goal)
FROM gap
GROUP BY source, property, sign
HAVING min(goal LIKE 'TBE-OP-%') = 0 AND max(goal LIKE 'TBE-OP-%') = 1
ORDER BY targets DESC, source, property, sign;
SQL
```

## What is checked

1. Lake first checks build freshness with `--no-build`. The existing incremental
   index proposes public canonical signatures. The exporter reads the compiled
   module of each proposed signature. Only the full application at the canonical
   propositions can admit a rule. The parser can miss declarations, in particular
   ones requiring additional hypotheses or a fixed universe.
2. [Cardinal adapters](../src/topology_by_example/harvesting.py) compose
   guarded order paths and specialize recognized bounds at ℵ₀ and the
   continuum. [Map adapters](../src/topology_by_example/relational.py) join
   registered maps, endpoint facts and transfer lemmas. Extend those tables
   to teach the search another construction. Closedness, separation, compactness
   and empty cases must all have evidence where required.
3. Every application is rechecked with Lean warnings as errors and
   `assert_standard_axioms`. Failed batches are split to isolate failures.
   `update --strict` returns a failure if any proposal was rejected. A scratch
   copy supplies checked facts and rules to ordinary construction search.
   The underlying canonical files are unchanged.
4. SAT closes each profile in both signs. Queries are keyed by their full
   assumptions. For an extension, an old satisfying model must satisfy all
   added clauses. Old refutations survive. Removed clauses and changed variable
   maps invalidate reuse. SQLite snapshots carry checksums. The profile join
   and ranking are recomputed. `--audit` compares exclusions and all profile
   coordinates to a fresh solver using the original theory API.
5. Proof reconstruction follows the implication clauses in any direction,
   including contraposition. It emits only used proof steps. Unit propagation
   may miss consequences visible to SAT. For missing profile facts the
   pipeline assumes the opposite sign and tries propagation again. A
   contradiction gives an implication whose premises are reduced to the
   ones needed by the proof. These templates appear in `refutations` and
   must pass Lean before use. Shared sufficient conditions use
   deletion minimization and can depend on the search order. `--limit N`
   bounds how many distinct shared reductions to replay, default eight.

Checks restores only the SAT state, runs discovery after the Lean build,
and uploads the report and proofs. A pull request that changes discovery inputs but
no Lean input runs discovery on main's cached build of the base commit instead
(`docs/agents/lean.md`). Main pushes save the next snapshot. Clean
runs also perform the cold audit. A cache miss merely makes the scan do more
work. For the original bounded experiments and their historical inputs see
[the experiment log](../notes/composition-experiments.md).
