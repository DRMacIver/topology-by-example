# The Stone–Čech remainder: integration audit

This is the separate mathematical and exposition check for S06, after the proof and prose passes. T15 is not discharged by this space: its general theorem about every infinite closed subset of βℕ still requires a proof.

## Construction and statements

The carrier is exactly the complement of the range of the principal-ultrafilter map, with the induced topology. The isolated principal points form an open set. Thus the subtype is closed in the compact Hausdorff space of ultrafilters. Nonemptiness has a constructed branch ultrafilter as witness.

The twelve direct values were checked against their declarations:

- Compactness and Hausdorffness are the closed-subspace and subspace instances.
- Zero-dimensionality follows from the explicitly proved clopen basis.
- Failure of the countable chain condition uses continuum many nonempty pairwise disjoint clopens, not only a large discrete subset. The branch codes are injective along a branch and distinct branches intersect finitely. A finite set cannot belong to a free ultrafilter.
- Failure of extremal disconnectedness uses the clopen classification and finite-difference inclusion criterion. If the closure of the union of the pairing-column clopens were A*, each column has infinitely many points in A. Deleting one selected point from each column preserves the upper-bound property but removes infinitely many points from A. This contradicts the closure being the least closed upper bound. Both the finite differences and injectivity of the selected sequence are proved.
- Failure of complete normality uses the proved closed embedding of βℕ, along with the existing theorem for βℕ. The embedding is the continuous extension of free column ultrafilters; projection to the column index gives a continuous left inverse, checked on the dense principal ultrafilters.
- Failure of scatteredness follows from absence of isolated points throughout the nonempty remainder. In any basic neighbourhood, two disjoint infinite subsets give an infinite subset omitted by the specified ultrafilter. A free ultrafilter containing that subset supplies a different point.
- Sequential discreteness is inherited by composing convergent sequences with the inclusion into βℕ, which is extremally disconnected Hausdorff. The proof never assumes that ℕ* is extremally disconnected.
- Failure of sequential compactness uses infinitude and sequential discreteness. An injective sequence cannot have an eventually constant subsequence.
- The three cardinality values all follow from the exact cardinality theorem. The deleted principal points are countable, strictly fewer than the two-to-the-continuum many ultrafilters. The branch-family lower bound alone is not used to assert the exact cardinality.

The four result pages were checked separately: clopen classification includes the empty set; the inclusion criterion has both directions; the closed-copy statement follows from the specific embedding declaration and its proved left inverse; and the exact cardinality result links to the existing cardinality of βℕ. Links from proofs refer to those results or existing general theorems. Reader-facing prose contains no project-internal framing. References to the clopen structure match Gillman–Jerison, 6S.2–4, pp. 98–99; the non-extremal-disconnectedness source is 6R.1, p. 98, with an independent direct proof supplied here.

## Database and verification

Twelve direct values settle all 57 main properties with the existing implication theory. A comparison against all 217 prior spaces found no identical complete signature. This is a database comparison, not a claim of mathematical novelty. No derived property values are stored.

The permanent module builds without warnings. The real content generator ran on a scratch copy containing the staged entry. The generated Lean check and subsequent full integration gates are recorded in the execution ledger after completion. Public deployment is not claimed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
