# The MAD Ψ-space: construction parcel

This implements S02 of the full literature shortlist. Gillman–Jerison, 5I, printed p. 79, was checked directly in the supplied reference. The family must be infinite, consist of infinite subsets of the naturals, and be maximal among almost-disjoint families. These are distinct requirements: maximality alone permits finite families, which would not supply the intended counterexample.

## Construction checked against the source

`Spaces/PsiSpace.lean` uses a tagged point for each natural number and a tagged point for each member of a family of subsets of the naturals. A set is open exactly when, for every added point it contains, it contains all but finitely many naturals from the associated family member. The topology and its finite-tail neighbourhood basis compile. No maximality assumption is hidden in the topology.

Verified in the standalone module:

- Every natural point is isolated.
- Basic neighbourhoods of an added point consist of that point and its family's set with a finite set deleted; every open neighbourhood contains one.
- Every singleton is closed, without almost-disjointness or infinitude assumptions.
- If all family members are infinite, the natural points are dense and the space is separable.
- If distinct family members have finite intersection, their added points have disjoint neighbourhoods. Together with the isolated points this proves Hausdorffness.

## Construction and proof requirements

All six requirements below are now implemented. The selected family extends the binary-branch family to fix its cardinality at the continuum; a separate existence theorem also implements the pairing-column seed. See [the separate audit](psi-space-check.md). Full checkpoint validation is recorded in the execution ledger.

1. Construct an infinite maximal almost-disjoint family in ZFC. Start with an infinite family of pairwise disjoint infinite sets, and extend it by Zorn's lemma. Prove the maximality consequence that every infinite subset of the naturals meets some family member in infinitely many points.
2. Prove first countability using the finite-tail basis. Prove local compactness and zero-dimensionality: the basic neighbourhood of an added point is a compact convergent-sequence space and, under almost-disjointness, is clopen.
3. Prove that the added-point set is closed and discrete, and infinite for the chosen family. Deduce failure of countable compactness and compactness.
4. Prove pseudocompactness from maximality. A continuous real function unbounded on the dense natural points yields an infinite selection with values tending in absolute value to infinity; its infinite intersection with a family member contradicts continuity at that member's added point.
5. Use the existing normal pseudocompact T1 implication to countable compactness for nonnormality. Use the realcompactness criterion to deduce non-realcompactness.
6. Resolve all 57 main properties using the actual selected construction, prove every additional assertion, then prepare and validate the space record. The database entry is now present in the worktree; public deployment is not claimed.

The independent mathematical check must compare the chosen family with every use of infinitude, almost-disjointness and maximality, and verify the tail topology against the formal definition. Existing almost-disjoint-branch machinery may be reusable, but its mere presence does not establish the required maximality.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
