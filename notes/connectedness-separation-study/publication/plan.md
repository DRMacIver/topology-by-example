# Conjecture 5: examples, formal proofs, and research record

Requested by the owner on 5 December 2026. This is a publication and
formalization task, not a resumption of the search for a Polish counterexample.
The owner requested the examples on the main site, auxiliary mathematics in
working notes outside the site, and a full account of attempted approaches,
their failures, and the remaining directions. The countable-dispersion theorem
is to be published, with its conclusion represented as a property.

The fetched `origin/main` at `bbb2ea41` was merged as `54d1df4d`. The merge
retains the later separable research and restores the two pre-existing drafts.
A later integration also merges main at `1ab13264`, including the expanded
30-property study and its updated witnesses. Generated certificates are
rebuilt from that study's selected recipes against the combined content.
Main already publishes the CH complete metric biconnected counterexample.
Its canonical modules use `Theorems.CompleteBiconnected*` and
`Spaces.CompleteMetricBiconnected`; their declaration namespaces are unchanged.

## Scope and evidence

| Deliverable | Starting evidence | Owner |
| --- | --- | --- |
| Oscillatory connected Polish punctiform graph | Independently checked informal proof in the scratch graph note | graph parcel |
| Proper compact Cantor clopen transversal in a totally disconnected Polish space | Independently checked informal proof in countable-carriers §5 | tree parcel |
| Polish dispersion-point tree with puncture having no countable clopen algebra π-base | Independently checked informal proof in separable-cut-algebras §11 | tree parcel |
| Two-point double of a Polish dispersion-point space, with nonliftable circle map | Informal proof in the scratch open-cover note §2 | double parcel |
| Countable-dispersion property and Polish biconnected implication | Existing complete Lean theorem `Conj5CountableDispersion` | coordinator |
| Existing auxiliary formalizations, further research results, and comprehensive history | Tracked research notes and scratch notebooks; individual status must be audited | coordinator |

The wider research record also includes countable-carrier resolutions,
countable matching quotients, gluing attempts, the unsplittable subgroup and
its hulls, countable-core reductions, the intersection theorem, two-core and
ultrafilter alternatives, and the closed-core kernel. Its inventory must
distinguish a proof from a proposed route and must not turn an unresolved
assertion into a theorem. No novelty is claimed.

## Parcel conditions

Workers read the repository guide, roadmap, Lean and content instructions.
They own only new `Wip/` modules with their parcel prefix, their staging space
directories, and scratch notebooks. They do not edit shared canonical files,
commit, run global validation, or clear caches. Use the canonical seed modules,
not superseded `Wip.Conj5*` construction copies. No `sorry`, new axiom, or
unproved construction datum may stand in for an actual example. Build targeted
endpoints with `--wfail`, and report exact theorem signatures and dependencies.
Return complete space pages and minimal verified property profiles in staging.

The coordinator integrates parcels, separately commissions mathematical prose
review, and runs the final incremental library build, lint, and full Python
suite once the canonical inputs are stable. Working notes remain outside the
site. The ordinary library root must not import research-only modules merely
to publish their source pages.

## Integrated outcome

All four selected examples have complete proofs and canonical space pages:
the oscillatory punctiform graph, compact Cantor-transversal strip, clopen
dispersion tree, and two-point Erdős dispersion double. The tree includes the
actual dispersion-point extension, its puncture's clopen algebra obstruction,
and its Polish compact-open binary function group. The final tree uses
boundary midpoints for child attachments, upper ports for collapse, and unit
steps from gluing nodes to arbitrary seed points; the locally finite cover
justifies the diagonal argument for this metric.

The countable-dispersion property and four basic implications are canonical,
including the Polish biconnected theorem. The CH example now also has its
separable-subspace obstruction, finite-complement result and countable core
recorded on the site. Two extra results record the clopen algebra obstruction
for the dyadic Erdős presentation and its dispersion-point extension's puncture.

The auxiliary research entry point includes the existing obstruction and
intersection proofs, the uniform connected-scale lemma, full restoration
dichotomy, closed core from a countable-to-one real map, and the perfect-core
reduction. The [working account](../working-notes/research-account.md),
[proof index](../working-notes/formal-proof-index.md), and 36-notebook archive
distinguish these proofs from discarded proposals and remaining informal work.

Integration removed 66 superseded construction modules after checking they
were identical to the canonical versions from main, modulo import paths.
The countable-dispersion and separable-subspace modules were promoted
separately. No Mathlib pin or set-theoretic assumption was changed.

A separate mathematical prose review checked every new published page and
the current research summaries against the formal endpoints. The review
corrected the tree's metric description, the generic-coordinate crossing
argument, several missing nondegeneracy hypotheses, and historical status
wording. The final tree and perfect-core statements received follow-up checks.
The [validation record](validation.md) gives the integration checks and input
fingerprints.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
