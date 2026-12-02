# Study automation batch 5: staged construction candidates

The owner resumed study execution on 2 December 2026 and requested three
parallel formalisation parcels, followed by mechanical construction search.
The baseline is 445 checked ZFC patterns and five additional checked diamond
patterns, out of 1,077 candidates. The 627 other patterns remain unresolved.
These counts are verified; the gains below are estimates, not new results.

## Ownership and expected outcomes

| Parcel | Owner | Expected study client | Status |
| --- | --- | --- | --- |
| [Solomon scattered space](batch-5/solomon.md) | `formal_katetov` | One ZFC pattern | Assigned |
| [Cantor cone with Suslin height](batch-5/suslin-cone.md) | `formal_long_product` | One diamond pattern; reuse the existing Suslin-line work | Assigned |
| [Good's Dowker manifold](batch-5/good-manifold.md) | `formal_pathless_cone` | Six patterns under a stated club-guessing principle | Assigned |
| Integration and propagation | Coordinator | Checked construction consequences and reproducible certificates | In progress |

The candidates' source audits and expected profiles are recorded in
`staging/candidates.json`. None is currently a verified witness. In particular,
the Suslin height must be a bounded compact interval, not the whole line; the
Good construction needs the stronger combinatorial principle in its source,
not an unverified attribution to ordinary diamond. A precise established
non-topological theorem may be deferred with its exact formal statement,
citation and disclosed dependency. The topological constructions themselves
must be proved.

Workers own disjoint Wip and staging paths, build only their changed endpoints,
and keep resumable notebooks. They deliver substantial construction packages,
not a stream of individual supporting-lemma milestones. The coordinator owns
shared files, the pending product-universe repair, promotion, search, generators
and final validation. No worker runs global tests, cleans the library cache or
changes Git state. Independent mathematics and exposition review precedes
promotion. New spaces may have partial profiles; the 28 study properties are
the priority.

Run inexpensive propagation as verified interfaces become available, retaining
partial profiles. Compile delta certificates before counting new resolutions;
refresh the full ZFC and conditional bundles once the integration is coherent.
Use one combined clean own-library build/lint and full pytest finishing gate;
do not repeat site and generator checks already covered by pytest. Check CI
nonblockingly at natural checkpoints and continue local work without waiting.

## Initial integration

The existing paracompact-times-compact theorem now allows independent carrier
universes. Its proof remains Mathlib's product instance; the targeted build
passed. This repairs the failure of the previously generated conditional
Dieudonne-plank/Nyikos-space witness without changing the mathematical statement.

The independently reviewed open-extension arc package is promoted as
`Theorems/OpenExtensionArcs.lean` with three canonical transfer records. The
coordinator checked the endpoint replacement argument, its nontriviality
hypothesis, and both directions of the local characterization against the
declarations and clauses. No mathematical or exposition issue remained.
The regenerated ContentCheck and SliceCheck endpoints both passed with
warnings treated as errors. This was a warm dependent rebuild, not the final
clean-library gate.

Tracked-recipe propagation generated 449 ZFC patterns in 14.3 seconds, exactly
four beyond the 445 baseline. Its complete certificate check is running, so
those four are not yet additional accepted resolutions. Conditional replay
recovered 15 additional diamond patterns and their complete witness/existence
certificate passed Lean. This retains all five previously accepted conditional
patterns and checks ten more. The conditional command currently reports zero
checked ZFC patterns because it was run independently while the ZFC bundle
was compiling; attach the checked ZFC run after that finishes. Outputs are under
`work/study-automation/batch5/`.

The Suslin audit found that the old D3 interface assumes a complete
nonseparable ccc ordered topological line; it does not prove existence from
diamond. The parcel now includes the tree-to-line bridge. A precise normal
splitting Souslin-tree existence principle, with a relative-consistency
citation, is an acceptable direct combinatorial context. Proving its
implication from diamond is a later refinement. Good's parcel similarly uses
the precise club-guessing-star principle instead of formalising V=L itself.
Neither change admits a topological construction as an unproved assumption.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
