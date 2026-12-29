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

[The award checker](../tools/check_awards.lean) compares the type of the
actual solution with the catalogue statement, its recorded polarity, and
any additional equivalence or consistency evidence. The Lean job includes
negative tests for incorrect, missing and unfinished proofs and wrong sides.

### Checking evaluation statements

Set `release` to the archive path and run this at the revision recorded
in the manifest.

```sh
uv run python -m topology_by_example.frontier_dataset typecheck-lean --questions "$release"
```

The check uses the public exports of the modules listed in the
archive (`check --public`). This is what a reader gets with a Lean `module`
header and ordinary imports. The checker proves by reflexivity that each
printed proposition agrees with the conjunction built from the signed
predicates. It checks the proof in the kernel and audits its axioms as
above. The existence question itself is left unanswered.

### Checking successive proof attempts

When developing answers to evaluation questions, you can reuse the imported
modules across attempts. From `lean/`, run
`lake env lean --run ../tools/check_catalogue.lean - modules.json stream --public`
with a JSON array of module names in `modules.json`. Send one JSON array of
claims per line on standard input, using the format of `catalogue.claim`.
The `--public` flag matches the default import visibility used by
`verify-answers`.
Only check trusted proof terms. Elaborating Lean code can execute tactics.

Some definitions have a public name and an opaque body. If a proof uses
Lean's `import all Foo` to unfold one of them, pass `--import-all Foo` to
`verify-answers`, or append `--import-all=Foo` after `stream --public`
for an interactive session. Use `--module` for each ordinary proof import.
Both options are repeatable. Specifying either gives the import list in
place of the default `TopologyByExample`. Record the chosen modules with
the attempt. These options affect proof elaboration only. The statement
check always uses the modules' public interfaces.

For each batch, the checker prints `[label, null]` for each success, reports
errors on standard error and ends with a line such as `{"failures":1}`.
For errors with a source location, the line and column refer to the
submitted proof string and both start at one.
Each batch starts with fresh elaboration and axiom-checking state. At end
of input the exit status is nonzero if any batch failed. Restart after
rebuilding any imported module. Use the regular one-shot checker for the
final submissions.

### Interpreting a checked answer

`verify-answers` checks an existence proof against the released proposition
`P` and a refutation against `¬ P`. For an independence submission it checks
`Nonempty (TopologyByExample.Forcing.IndependentOfZFC P)`. The
[certificate](../lean/TopologyByExample/Forcing/Certificates/Basic.lean)
supplies a closed sentence of set theory and two countable transitive
models of ZFC that disagree about the sentence.

Review the translation of the question into that sentence before accepting
an independence submission. The certificate relates the sentence to `P`
by an equivalence in the ambient universe. Agreement there alone cannot
establish that the sentence expresses the question in the two models.
For instance, a different independent sentence or its negation could have
the same truth value as `P` in the ambient universe. Also, two Lean
implications from different hypotheses do not supply the required models.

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
