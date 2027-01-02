# Checking the catalogue and studies

Lean proves the mathematical inputs. Python computes their consequences.
Builds, checks and lint never generate Lean source.

## Reproduce the checks

From the repository root, with the pinned Mathlib cache installed, run

```sh
(cd lean && lake build --wfail)
uv run python -m topology_by_example.catalogue
uv run tools/check_awards.py
(cd lean && lake env lean --run ../tools/RankExport.lean) | diff -u data/cardinal-ranks.tsv -
uv run python -m topology_by_example.study_replay
uv run pytest
```

Continuous integration also runs Batteries' environment linters on the library. Linting all of it at
once can crash a desktop machine, so `lake lint` accepts only selected modules.

The library build checks handwritten mathematics. It does not read the
Markdown records. The catalogue and award tests run against the resulting
compiled modules. Rebuild after editing Lean. A content-only edit can reuse
the compiled library.

If upgrading an old checkout, move any ignored
`lean/TopologyByExample/OpenProblems/Solutions/LinkCheck/` directory out
of the source tree before building. The solutions glob would still find those
obsolete modules.

## What Lean checks

`catalogue.py` reads the original carrier types, definitions, hypotheses,
signed facts, implications, operator laws, family conditions and proofs. It
passes structured data to [the fixed checker](../tools/check_catalogue.lean).
Use `uv run python -m topology_by_example.catalogue spaces --only real-line --json`
to inspect selected claims. Omit `--json` to check those claims.

The checker elaborates the recorded proof term, declaration application or
instance at the required type. It closes the local hypotheses, checks the
result in the kernel and rejects unfinished terms and dependencies outside
Lean's standard axioms. A record that only cites a general result supplies no
independent formal statement. For these, the check establishes that the named
declaration exists and audits its axioms. It cannot verify the prose.
The Mathlib crosswalk also checks declaration kinds and defining modules.

For the forcing tables, `uv run python -m topology_by_example.catalogue
universe-profiles universe-interpretations universe-rules universe-joint`
checks the thirteen Boolean values of each exact profile, their interpretation,
each signed implication, and every listed joint model. The interpretation
check reads the internal predicates in the universe of sets. It checks the
field order of the whole profile against the topological statements. For
each other predicate it checks an equivalence with a signed proposition
or, for a sufficient condition, the implication in the direction used.
The latter cannot supply a witness to the opposite sign.

For each of the fourteen further properties the checker also asks for a
`HasSentenceZF.{u}` proof at an arbitrary universe level and an `Interpretation`
of that internal predicate as the named catalogue property. The interpretation
takes a single closed first-order sentence. It proves its meaning for every
transitive ZF model at universe level zero and the equivalence to the catalogue
in the full universe. These checks include both signs even where an older
reduction only supplies one. For example, a theorem about a model of
`LabelCovers.LabelsIn` still has that premise. A theorem about `¬ Internal.L M`
directly refutes the model-relative separability statement.

Each rule uses the ordinary propositions from the table and
the named theorem must have the full type of the implication. If the
mathematical proof uses a cardinal equality or a different formulation
of a counterexample, prove the conversion in Lean. A joint claim uses a
single existential quantifier over countable transitive models. If it names
a profile, all thirteen values and the listed extra principles must hold
in that same model. A partial claim gives only the listed predicates.
[The table](../notes/forcing/universe-theorems.yaml) records the arguments
and any projection needed to select fields of a stronger theorem. A
construction starting from a model with a supercompact cardinal retains
this hypothesis in the checked claim. The interpretation theorem concerns
the universe of sets. We do not assert that the external universe and a
countable transitive model satisfy the same principles. Computation of
consequences from these inputs is external to Lean. Applying a rule
inside a countable transitive model also assumes that its proof can be
carried out in ZFC. The checker does not verify this. The `universes matrix --csv` test
replays each deduction with only its cited rules. For each witnessed
sign it starts with a single checked model claim and verifies that the
cited rules give both the sign and all thirteen exact values.
The `universes matrix --full --csv` export gives one witness for each
distinct assignment to all 27 properties. Its replay starts with that
claim alone and checks every sign using only the listed rules. If several
claims suffice, an unconditional witness takes priority.
The `universes matrix --summary` command counts answers by property and marks
cases where a sign has only conditional witnesses. With `--csv` the columns
are disjoint. Each question contributes exactly once, so each row sums to
the number of profiles selected.

[The award checker](../tools/check_awards.lean) compares the type of the
actual solution with the catalogue statement, its recorded polarity, and
any additional equivalence or consistency evidence. The Lean job includes
negative tests for incorrect, missing and unfinished proofs and wrong sides.

## What the external checks establish

For [profile families](../content/README.md#families-of-profiles-profile-familiesidmd),
`uv run python -m topology_by_example.catalogue profile-families` checks the
property definitions, the common realisation theorem and each generator
against the compiled library. Neither the build nor this check counts unions.

Run `uv run tools/profile_dag.py families --verbose` to inspect the inputs
and count distinct profiles. Each changed coordinate must belong to a
generator whose entire set of changes is present. This test also supplies
witnesses for partial requests in the profile DAG. Conditional generators
are combined only under a common assumption with recorded consistency.
The bounds snapshot projects onto the requested properties and takes the
maximum with other lower bounds, since different sources may overlap.
Distinct partial profiles guarantee distinct completions on a larger list.

The sections `profile-evidence`, `finite-t0`, `finite-sum` and `compact-inputs`
check the inputs to the [profile bounds](../notes/scoring/reuse/implementation.md).
For each signed solution the checker asks for the corresponding proposition on
the exact carrier or the negation of the specified existential in `Type`.
Only the checker imports solution modules. In the finite T₀ case it checks the
32 predicate meanings and every clause against the finite-space rules.
Each resulting clause retains both ambient hypotheses. The profile solver also
combines clauses by cases on CH and tests whether proposed inputs to total
operators admit any image. These are external deductions. The candidate inputs
themselves carry no proof status.

For disjoint sums the checker verifies the selection declarations, predicate
bindings and the individual invariance and transfer proofs. SAT checks each
sum law on nonempty inputs and fills a missing input bit only if the opposite
sign is impossible. To count a projected output, require a nonempty choice
of summands certified neutral outside its changed coordinates and a supplier
for every change. The two fixed-point classes are disjoint. Refining a
restricted class by two further coordinates contributes only the difference
between its refined and ordinary counts. The larger counts use a C++20
accelerator when `g++` is available. Small cases and the portable fallback
use a CNF with uniquely determined auxiliary variables. Tests compare both
against exhaustive selection of summands.

The count also separates the two signs of vanishing Euler characteristic on
spaces with finitely generated homology. Adjoin copies of a figure-eight
(characteristic −1) and of a point, an interval, or a sphere with a
figure-eight (characteristic 1). The interval case excludes isolated points and the
sphere case excludes H-space structures, so the three sets of signatures are
disjoint. A marker must differ from every connected correction in a known
sign.

The summands also include products of unconditional nonempty inputs with a
fixed list of nonempty partners. This step runs once, without feeding products
back as factors. Unit propagation on the reduced ZFC clauses can leave bits
unknown. Changing the clause presentation can therefore change the witnessed
count even when the theory is logically equivalent.

If a connected factor admits a fixed-point-free homeomorphism, it acts on
every clopen subset of the product without fixed points. The catalogue checks
both orientations of this argument. It rules out a clopen copy of a marker
with the homeomorphism fixed-point property. It gives no bound on the number
of clopen sets, so the two group coordinates still require separate evidence.
Within each count, summands with equal supports can be taken together. When
a smaller support already supplies a bit, dropping that supply from a larger
one preserves the requirement that the bit be present. The all-zero summand
is retained so that the empty set of changes still has a witness.

For Compact Hausdorff spaces the catalogue checks the order of all 28 predicates
and four construction theorems under `StudyInputs`. The study counter verifies
that every candidate extends to the auxiliary flags in `Compatible` and that
all twelve required starting words have unconditional recipes. It takes the
union of the resulting ten words with the recipe set. A proof of existence
supplies a study word without supplying a named summand for global counting.

For the six handwritten decision procedures, [the exporter](../tools/study_inputs.lean)
reads the clauses, base rows, top space, open rows and decisions from Lean.
The catalogue test compares them to the Python algorithm, including the first
violated clause or ordered list of operands. Lean checks the property at each
coordinate and the types of the correctness, completeness and count theorems.
This includes the assumptions and exceptional rows of conditional results.

For [π-Base implications](agents/tools.md#replaying-π-base-theorems), SAT
selects supporting catalogue rules. A separate Python check verifies that
those rules suffice for each implication in its original direction. The
source statements serve only as queries.

For [sparse studies](agents/sparse-studies.md), SAT projects the catalogue
theory onto the study properties. Python independently evaluates every selected
construction using the proved inputs. Each claimed bit must follow, including
negative bits. Assumptions are local to their recipes. Missing witnesses remain
visible, and a conditional witness never counts as an unconditional example.

For [Artinian spaces on all 312 properties](../notes/artinian/README.md),
`uv run python notes/artinian/decision.py` checks the named exclusions
against the current theory and counts the cardinal cases with the row
engine. The longer `uv run python notes/artinian/replay.py --proofs`
checks finite refinements against the compiled library, constructs the
examples and tests their complete profiles and cardinal requirements.
The finite catalogue input and its archived revision are described in
the [reproduction instructions](../notes/artinian/README.md#finite-inputs).

For [partition topologies](../notes/partitions/README.md),
`uv run python -m notes.partitions.classify --proofs` checks the construction
interfaces and matches each infinite-block signature to a unique full
assignment. The finite-block cases use the Artinian classification.
The replay also checks the exclusions and their axiom contexts. It
keeps assumptions involving measurable cardinals separate from the
registry of consistency results relative to ZFC.

Lean has no theorem asserting that these external computations are correct.
They rely on the record interpretation, the Python rules and the counters. The
study construction lemmas under `StudyCertificates/` take explicit mathematical
premises. Tests check the relevant profiles and clauses against the catalogue
and calculate the numerical bound.

## Adding evidence

Write new proofs and definitions in their subject modules or write the
original proof term in the corresponding record. Keep the assumption and
witness data in the records. Use a fixed reader of compiled declarations or
an ordinary test to check derived data. Research matches remain proposals
until supported by a checked claim.

Authoring tools may create source once. [Open-problem mining](knowledge-tooling.md)
can draft statements and append newly admitted definitions. Space and textbook
starters leave existing proof files alone. After creation, edit the source
directly. Subsequent checks use the edited source. This also applies to
historical proof modules retained as library inputs.
