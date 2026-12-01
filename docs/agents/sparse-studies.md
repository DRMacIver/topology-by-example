# Sparse study record and proof contract

A sparse study extends a normal study with `sparse: {certificate: certificates/<id>/manifest.json}`.
The path is relative to the content root and may not escape it. The referenced JSON
is a generated artifact: ordered property ids, candidate patterns, reconstructed
witness recipes, canonical mathematical-input digest, stable Lean module/declaration
names and generated-source digests. It is never hand-maintained canonical data.
Sparse studies omit `base_spaces`, `top_space`, `combine`, `chains` and dense
`conditional` completeness claims. They do not assume closure under any operator.

The candidate table is a cover, not a list of realised combinations. Its complement
is refuted by the topological coverage theorem. Listed unconditional recipes are
re-evaluated against canonical Lean-backed facts. Other candidates are `unresolved`
until a linked, researched problem asks the question; a conditional recipe is only
a conditional witness, and establishes independence only with a separately proved
conditional refutation and cited consistency on both sides. Explicit conditional
recipes carry their axiom list; their signed patterns are derived, not stored.

For publication, a sparse record names the generated classification module and
correctness, coverage and bounds declarations. Generated SliceCheck assertions bind
the actual ordered property expressions and candidate/witness tables to those
declarations and check standard axioms. The manifest's generation/verification
status never independently establishes a theorem. A record without its Lean proof
interface is draft material, even if someone edits its JSON status to `checked`.

The standalone bundle verifier regenerates or compares source bytes, checks exact
canonical-input digests and the Lean/Mathlib pin, compiles prerequisite modules then
classification in a controlled fresh directory, and records successful output
hashes. Stale or failed verification cannot reuse old compiled output as evidence.
The six existing dense studies retain their current record and proof interfaces.

## Integration and verification interface

A sparse study uses the following front matter, with the `lean` map copied exactly
from the generated manifest:

```yaml
name: The ordered property study
properties: [property-one, property-two]
sparse:
  certificate: certificates/study/manifest.json
  conditional_recipes:
    - recipe: "some-space"
      axioms: [some-axiom]
lean:
  module: TopologyByExample.Slices.Study.StudyClassification
  correctness: TopologyByExample.Slices.Study.Classification.classify_correct
  coverage: TopologyByExample.Slices.Study.Classification.topology_cover
  bounds: TopologyByExample.Slices.Study.Classification.bounds
```

`conditional_recipes` is optional. A study may stay `in_progress: true` while its
research is unfinished. Strict publication rejects every unresolved candidate
without a researched open-problem record; a manifest's `generated-unchecked` or
forged `lean-verified` string never changes that rule. Existing open questions
must also be updated when a canonical space or conditional independence settles
them, even if that space was omitted from the explicit witness inventory.

Generate the three module files and both identical manifest copies in one command:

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

After registration, run the normal generated content/slice check once. It binds
exact table dimensions, every ordered property expression, every candidate,
every witnessed bit pattern and carrier, the classifier, universal topological
coverage, numerical bounds, and conditional witness proofs. All named proof
endpoints are checked for standard axioms. There is no enumeration of the full
Boolean cube in this path. Candidate projection itself has an explicit safety cap;
a non-sparse projection fails instead of attempting all 2^28 assignments.

The CLI `table` returns only candidate entries, plus `total_assignments`,
`outside_cover` and the coverage declaration. `status` counts the symbolic
complement among refutations only when the proof interface is present. `decide`
queries any assignment directly. Site controls use the same candidate map and
complement result; bounded Node verification accepts explicit query lists.

The coordinator owns final canonical registration, regenerated checks, source
crosswalk differences, the real 28-property certificate, and full batch checks.
No changes to the six existing dense study records are needed.

This integration note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
