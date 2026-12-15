# Sparse study record and proof contract

A sparse study extends a normal study with `sparse: {certificate: certificates/<id>/manifest.json}`.
The path is relative to the content root and may not escape it. The referenced JSON
is a gitignored generated artifact: ordered property ids, candidate patterns, reconstructed
witness recipes, canonical mathematical-input digest, stable Lean module/declaration
names and generated-source digests. It is never hand-maintained canonical data, and is
generated on demand from the tracked `content/certificates/<id>/witnesses.json` (which
records only the selected witness recipes in `proof_index` order, `module_prefix`, and
per-study generator flags) whenever missing or stale.
Sparse studies omit `base_spaces`, `top_space`, `combine`, `chains` and dense
`conditional` completeness claims. They do not assume closure under any operator.

## What each check establishes

Lean checks the catalogue implications and the constructions. The SAT solver runs
outside Lean. Its input is the table of signed laws that Lean checks, plus one
positive unit clause for each ambient assumption. The order of the properties
determines their one-based variable numbers. Side conditions follow the properties.

Python enumerates projections by blocking just the selected property bits after
each model. A separate check reads the Lean input in `lean/StudyData/laws.json`.
It demands a model for each candidate in turn, excludes its projection, and finally
requires UNSAT. A missing, duplicated or inconsistent candidate fails this check.
The solver and the code connecting the two representations are part of the trust
boundary for exhaustiveness. A SAT model alone never establishes that a space exists.

Lean checks each example with the reusable recipe verifier, including its ambient
hypotheses and every positive and negative coordinate. The resulting theorem gives
an unconditional lower bound. A conditional example has an explicit list of
assumptions. Independence also needs a separately proved conditional refutation
and consistency evidence for both sides. Candidates without a resolution stay
unresolved unless linked to a researched open problem.

The full build imports these proofs through `Generated.SliceCheckSparse`.
It also builds the separate compact Hausdorff corollaries. Those derive flags
from the relevant implications on a space, independently of SAT enumeration.
Standalone experiments use their own bundle verifier. Dense studies are unchanged.

## Integration and verification interface

A sparse study uses the following front matter, with the `lean` map copied exactly
from the generated manifest:

```yaml
name: The ordered property study
properties: [property-one, property-two]
sparse:
  certificate: certificates/study/manifest.json
  allow_unresolved: true
  conditional_recipes:
    - recipe: "some-space"
      axioms: [some-axiom]
lean:
  module: TopologyByExample.Slices.Study.AllWitnessRows
  realises: TopologyByExample.Slices.Study.Witnesses.realises
  lower_bound: TopologyByExample.Slices.Study.Witnesses.lower_bound
  theory: TopologyByExample.Generated.StudyTheory.topology_satisfies
```

`conditional_recipes` is optional. `allow_unresolved` is also optional and defaults
to `false`; only an actual YAML boolean is accepted, not a string or number.
With the default, publication rejects every unresolved candidate without a
researched open-problem record. Explicit `allow_unresolved: true` permits a
published incomplete study whose remaining candidates retain the `unresolved`
outcome. It does not declare these candidates open in the literature. A study may
instead stay `in_progress: true` while it remains hidden draft material.

The opt-in suppresses only the missing-resolution diagnostic. It does not waive
the independent check of SAT coverage, current mathematical-input or generated-source digests,
the exact proof interface, complete signed recipe profiles, explicit consistent
axiom contexts, or the rechecking of conditional witnesses. A manifest's
`generated-unchecked` or forged `lean-verified` string grants no proof authority.
Existing researched questions must still be updated when a canonical space or
conditional independence settles them, even if that space was omitted from the
explicit witness inventory. Dense studies retain their existing policy.

For installed studies use the [shared generator](#regenerating-from-a-selected-manifest).
For a standalone experiment with no shared library, generate the three module files
and both identical manifest copies together.

```sh
PYTHONPATH=src python tools/study_certificate_bundle.py \
  --spec SPEC.yaml --inventory INVENTORY.json \
  --module-prefix TopologyByExample.Slices.Study \
  --output-dir lean/TopologyByExample/Slices/Study \
  --manifest-output content/certificates/study/manifest.json
```

Use the same arguments with `--check` for source/manifest freshness, or `--verify`
for kernel checking. Each call regenerates expected sources from current content
in memory. Verification first performs one
`lake --no-build --rehash --wfail build +<import>:olean ...`: it refuses stale or
cold dependencies and never builds Mathlib or clears caches. The coordinator
prepares the pinned cache/library once, then retries. It compiles the three modules
in dependency order with warnings as errors, preserving a fresh namespace overlay
so old generated modules cannot satisfy new imports. Successful evidence hashes
the manifest, canonical Lean inputs and pins, verifier, and all three modules'
`.olean` companions; identical successful artifacts can be reused. A failed check
removes prior success evidence. Logs and compiled caches are derived artifacts,
not canonical records; place standalone verification outputs under ignored `work/`
where possible, or exclude them when committing generated sources.

### Witnesses from existence theorems

A recorded unconditional solution can supply a space without a named carrier.
To select one, pass the study ID, solution ID and target bit string in study
order. For example:

```sh
PYTHONPATH=src:tools uv run python tools/gen_study_bundles.py \
  --add-solution polish-spaces:TBE-OP-5490:0010000000001000110100100111111
```

The flag is repeatable. A conflicting selection fails. Ordinary regeneration
reuses the resulting `solution(tbe-op-5490)` entry in the manifest. This syntax
denotes a whole witness and cannot be nested in other constructions. The
generator matches complete generated existence statements with a ledger entry
marked `proved`, then reconstructs every signed coordinate and every ambient
hypothesis on the same carrier. It rejects an incomplete or incompatible
profile even if all the requested facts hold on different spaces.

For these entries the library chooses a carrier from the existential proof and
keeps its entire profile together. The generated assertions check the existential
statement at the corresponding table position. No new grid row is added.

### Checking the installed studies

```sh
uv run python -m topology_by_example.study_replay
uv run tools/gen_study_bundles.py --library-only
(cd lean && lake build --wfail TopologyByExample.StudyCertificates)
```

The first command needs only the content and tracked selections. It enumerates the
SAT projection and evaluates selected constructions under the signed rules, reporting
unconditional, conditional-only and missing patterns separately. It does not search
for additional witnesses. The Python suite also compares the fresh projection with
the installed candidate table and rechecks the recipes.

The last two commands run the full Lean check after the usual cache setup.
`Generated/Recipes/` is a local build input, generated from all studies together.
Regenerate it after changing mathematical inputs or selections. The default library
and open-problem solutions build independently of the tables. The optional target
also builds the study-specific corollaries of the solutions.

### Regenerating from a selected manifest

Run `uv run tools/gen_study_bundles.py` after selecting new recipes or changing
mathematical inputs. Then run `uv run tools/gen_content_check.py` to refresh the
catalogue proofs and the import list. `--check` checks reproducibility of the
tracked inputs and manifests. `--output-root work/NAME` prepares a separate delta.
`--manifests-only` refreshes the ignored manifests.

The tracked `witnesses.json` records unconditional choices. Conditional choices
live in the slice record. The compiler visits both sets before assigning final
programs to shared nodes. The following data are regenerated together.

- `lean/StudyData/laws.json` holds a catalogue theorem name, signed hypotheses
  and a signed conclusion for each implication. Zero denotes contradiction.
  `Generated.StudyTheory` checks the curried type of each theorem against that
  table and proves clause satisfaction for every space.
- `lean/StudyData/<id>.json` holds one group for unconditional examples and
  one per ordered axiom context in order of first appearance. A group contains
  the words, corresponding roots and a DAG in dependency order. A singleton
  node identifies a seed. Other nodes give an operator, two child indices
  and a list of rule numbers. Unary operators ignore the second child.
- `AllWitnessRows.lean` binds the property order, verifies each group, and
  proves injectivity and the lower bound for the unconditional examples.
  Word order puts the first property in the least significant bit. The
  unconditional table is sorted by word. Conditional tables preserve input
  order within the context, including distinct recipes for the same word.

The compiler regenerates the ignored shared Lean bindings under
`Generated/Recipes`. They connect the signed facts and transfer rules to the
named content checks. Even rule numbers refer to shared implications and
odd numbers refer to operator-specific transfers. A named composite replays
its derived facts from its arguments and its asserted facts. The ordinal
interval used in the planks is represented by its proved homeomorphic copy
on the one-point compactification of the naturals.

The command-line table includes only the projected candidates and reports the
size of their complement. The site links to the proved implications and
indexed witness proofs. A manifest status string alone grants no verification.

### Resolution counts and assumptions

The status report preserves `rows.unresolved`: it counts candidates without an
unconditional witness or an existing researched-open/independent classification.
A one-sided conditional example does not change that outcome. The ZFC bounds in
`realised` continue to use only the unconditional witness lower bound and the
candidate-cover upper bound.

Additional status fields count distinct candidate patterns:

- `rows.conditional_only`: conditional witness patterns after removing
  unconditional and independent patterns;
- `rows.conditional_refuted_only`: candidates with a formal conditional
  refutation, after also removing the conditional witness patterns;
- `rows.checked_resolved`: the union of unconditional, independent and
  conditional witness/refutation patterns;
- `rows.without_checked_resolution`: candidates outside that union;
- `conditional_contexts`: each sorted explicit axiom list, its number of distinct
  `witness_patterns`, and its additional `conditional_only` patterns. Contexts
  with refutations also report `refuted_patterns` and `conditional_refuted_only`.

Repeated recipes or overlapping contexts never increase the union count. Counts
within different contexts may overlap and must not be added together. Researched
open questions retain their separate outcome and problem links. A conditional
example may answer existence under its assumptions while the ZFC question stays
unresolved; one conditional side alone does not establish independence.
Conditional refutations come only from applicable status-`lean` clauses with
formal declarations and formal axiom statements; their assumptions remain
explicit. Resolution credit also requires recorded consistency evidence for the
whole context; it is never inferred from the conditional deduction itself.

`resolution_counts_checked` is true only when the study has its formal Lean
interface and the current sparse report passes every validation check. Otherwise
the new checked counts are conservatively zero, every candidate is included in
`without_checked_resolution`, and no checked context counts are returned. The
existing outcome counts remain diagnostic data; callers must not present them as
verified coverage for an invalid report. This flag describes the current content
contract, not a new runtime kernel check; canonical publication still requires
the generated interface assertions and the coordinator's Lean gate.

The coordinator owns final canonical registration, regenerated checks, source
crosswalk differences, the real 28-property certificate, and full batch checks.
No changes to the six existing dense study records are needed.

This integration note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
