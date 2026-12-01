# Stone–Čech structure: completion audit for T15

This audit checks the statements and prose separately from their implementation. The source statement in Gillman–Jerison, Problem 6O.6, was rechecked directly: every infinite closed subset of βℕ contains a copy of βℕ. The theorem here proves a closed embedding into that subset, which is the same assertion because the embedded domain is compact and the target is Hausdorff.

## New theorem pages

1. `infinite-hausdorff-disjoint-open-sequence` states precisely Mathlib's `exists_seq_infinite_isOpen_pairwise_disjoint`: infinitude and Hausdorffness are explicit, and all chosen open sets are infinite. Its proof first obtains nonempty open sets and then groups infinitely many of them in each member of the final family. The nondiscrete case keeps a nonisolated point outside the closures of the finitely many sets already chosen. The complements of those closures are open; the exposition was corrected to say this explicitly before integration.
2. `stone-cech-infinite-closed-copy` matches `exists_closedEmbedding_of_infinite_isClosed`. The support lemma needs only infinitude; closedness is used later for compactness of the target. Relatively disjoint open sets need not be disjoint in the ambient space. The proof therefore subtracts the finitely many earlier supports on the naturals, proving both that the resulting sets are disjoint and that each still belongs to its selected ultrafilter. The index function may take an arbitrary value off their union. Its induced map is continuous, and the continuous extension into the compact closed subset has this map as a left inverse after inclusion. Equality on principal ultrafilters extends by density in the Hausdorff codomain. Thus injectivity and closed embedding follow without an extra set-theoretic assumption.
3. `stone-cech-no-convergent-injective-sequence` matches `not_injective_of_tendsto`. The declaration assumes convergence along the natural-number at-top filter. Sequential discreteness of the extremally disconnected Hausdorff compactification makes the sequence eventually constant, contradicting injectivity at consecutive sufficiently large indices. The same obstruction in the remainder was already proved by inclusion.
4. `stone-cech-closed-not-extremally-disconnected` matches the existential closed-subspace statement. Its witness is exactly the nonprincipal-ultrafilter subtype already used for the remainder. It does not assert failure of extremal disconnectedness for every closed subspace.

## Full T15 requirement mapping

- **Clopen structure of ℕ*.** `Spaces/StoneCechRemainder.lean` proves a clopen basis, nonemptiness exactly for infinite indexing sets, classification of all clopens, inclusion modulo finite difference and equality modulo finite differences. The space's clopen-subsets and clopen-inclusion result pages expose the classification and criterion; the zero-dimensionality page records the basis.
- **Copies in infinite closed subsets.** The new theorem above proves the full quantified statement, beyond the previously constructed particular copy in ℕ*.
- **Absence of convergent injective sequences.** The new βℕ page and the existing sequential-discreteness and failure-of-sequential-compactness pages for ℕ* supply the two cases.
- **Failure of hereditary extremal disconnectedness.** The new closed-subspace witness page combines the existing proved extremal disconnectedness of βℕ with the proved failure for ℕ*. The remainder's value page gives the full diagonal-deletion proof.

The construction and results are packaged on βℕ and ℕ*; no implication from general compactness is asserted. T15 has no additional independent assumptions or unresolved subcase. Its final verified-in-worktree status is conditional on the integration gates recorded in the execution ledger; no public deployment is claimed.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
