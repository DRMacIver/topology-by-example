# P-point homogeneity and closed-subspace helpers

This is a recoverable dependency package for the continuing CH puncture
nonnormality proof. The conditional nonnormality theorem is not yet proved
and must not be published from this handback.

## Files

| Worker module | Suggested canonical module |
| --- | --- |
| `Wip/B2PointedClopenExtension` | `Theorems/PointedClopenExtension` |
| `Wip/B2PointedCorrespondence` | `Theorems/PointedClopenCorrespondence` |
| `Wip/B2PointedBackAndForth` | `Theorems/PointedClopenBackAndForth` |
| `Wip/B2PPointHomogeneity` | `Theorems/PPointHomogeneity` |
| `Wip/B2ClosedParovicenkoSubspaces` | `Theorems/ClosedClopenSeparation` |
| `Wip/B2PPointClosedIntersection` | `Theorems/PPointClosedIntersection` |

Namespaces remain `TopologyByExample.ClopenPatterns`,
`TopologyByExample.SpecialPoints`, and `TopologyByExample.StoneCechRemainder`.

The reader record is
`staging/theory/b2/theorems/ch-p-point-homogeneity.md`, with bibliography
addition `staging/theory/b2/puncture-bibliography.yaml`. No new space or
property is introduced.

## Mathematical endpoints

`StoneCechRemainder.exists_homeomorph_pPoints` proves that under CH any two
P-points of the existing canonical remainder are carried to one another by
a homeomorphism. The more general `exists_pointed_homeomorph_of_ch` keeps
the compactness, Hausdorffness, zero-dimensionality, no-isolated-point,
countable-separation, infinite-G-delta-interior and weight hypotheses
explicit for two spaces.

The new countable extension step first uses the existing unpointed matching
construction. If point membership is wrong, it changes the target clopen
inside the countable signature fibre through the P-point. This fibre is a
neighborhood. A retained second point in that neighbourhood preserves the
opposite-side finite-pattern witnesses. Thus the previous substantial
fibre-splitting proof is reused. The recursion reuses the unpointed history
union and adds the distinguished-point invariant. Its fallback is proved
unused by well-founded induction.

`CountableSeparation.closed` proves closed heredity in compact
zero-dimensional Hausdorff spaces. It lifts clopens from the closed subspace
and trims each lift by finitely many earlier opposite lifts before applying
the ambient separator.

`CountableSeparation.isPPoint_of_intersection` proves the precise auxiliary
lemma needed later: if a closed subspace meets the closure of a countable
union of clopens in just one point, that point is a P-point of the closed
subspace. Sigma-compact subsets avoiding that point have closures avoiding
it, by enlarging them to countable clopen unions and applying separation.

The coordinator has identified and owns an integration refactor: expose the
signature-preserving homeomorphism reconstruction once in canonical
`ClopenHomeomorphism`, then make the existing unpointed and new pointed
results consequences. The frozen worker files retain the reviewed proof
until this coordinated refactor.

## Source correspondence and continuing boundary

Jan van Mill's primary 1986 paper was read in full from its scan. Page 82
cites Rudin's CH P-point homogeneity result and uses it in the puncture
reduction. The present proof gives a homeomorphism of the whole remainder
carrying the chosen points, by a pointed version of the already proved
Parovičenko construction. Rudin's original 1956 paper has not independently
been checked; the bibliography cites the checked van Mill source.

The one-point-intersection argument is the first paragraph on p. 82. The
remaining source lemma constructs a closed Parovičenko subspace through an
arbitrary point, making that point a P-point of the subspace. It is still
under construction. Example 1 then requires a Parovičenko remainder,
a closed P-set quotient, and a nonnormal puncture. The existing deleted
ordinal square can supply the ordinal obstruction in place of the source's
auxiliary triangle, with that proof variation recorded explicitly. Neither
of these outstanding pieces is claimed by this package.

## Focused evidence

All six handwritten modules built without warnings, and all six passed
individual environment lint. The real scratch-content generator passed in
10.792 seconds; its generated module built in 23 seconds. Logs are in the
ignored B2 notebook (`pointed-package-build.log`,
`pointed-intersection-build.log`, `pointed-package-lint.log`,
`pointed-generator.log`, `pointed-generated-build.log`). The temporary
generated Wip file was archived and removed. Final fingerprints and the
scratch content are under `work/unified-execution/b2/pointed/`.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
