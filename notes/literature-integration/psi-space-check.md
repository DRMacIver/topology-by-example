# The MAD Ψ-space: construction and exposition audit

S02 is implemented by the almost-disjoint-family theorem module and the three Ψ-space modules. This audit was performed after the proof and prose passes, before promotion. No unproved assertion is being used as a property value.

## Source and choice of representative

Gillman–Jerison, Problem 5I, p. 79, supplies the construction and its first countability, complete regularity, separability, pseudocompactness and failures of countable compactness and normality. The topology matches the source: isolated naturals and cofinite tails of the corresponding family member at each added point.

The selected family has an additional explicit requirement: it contains the infinite sets coding every binary branch. Those sets are pairwise almost-disjoint, so the proved maximal-extension theorem applies. This supplies continuum many distinct added points. The upper bound follows because all family members are subsets of the naturals. An arbitrary infinite maximal almost-disjoint family would not fix its cardinality this way; no cardinality assertion about every maximal family is made.

The maximal-extension proof applies Zorn's lemma to almost-disjoint families. Chain unions retain infinite members and finite pairwise intersections. Maximality implies that every infinite set of naturals meets some member infinitely often. This is proved, not supplied as an axiom. A separate corollary extends countably many disjoint pairing columns to obtain an infinite maximal family.

## Statement/prose comparison

- **Topology and basis:** `PsiSpace.isOpen_iff` and `exists_basic_subset` give exactly the finite-tail topology in the definition. Natural points and family points are separate constructors, so they cannot coincide. The selected family is a subset of the power set of the naturals, not a family with repeated labels for one set.
- **First countability:** `nhds_point_hasBasis` uses all finite subsets of the naturals; this index type is countable. The isolated natural points have principal neighbourhood filters.
- **Hausdorffness:** finite intersections permit disjoint tails for distinct family points; natural points can be omitted individually. No assertion of separation is made for arbitrary families without almost-disjointness.
- **Compact neighbourhoods:** each basic tail plus its added point is the range of a cofinally convergent map with its limit. The open-cover proof in the value page states the same compactness argument. This works without Hausdorffness; closedness of these compact sets is used only after Hausdorffness has been proved.
- **Zero-dimensionality:** the resulting compact open neighbourhoods are clopen in the Hausdorff space, and natural singletons are clopen.
- **Density/separability:** infinitude of every member is required. A cofinite tail of a finite member could be empty, so no density conclusion is made without that assumption.
- **Pseudocompactness:** failure of an upper bound on the naturals gives choices with values above their indices. Their range is infinite even though the choices need not be injective. Maximality gives an infinite intersection with one family member. Removing the finite continuity exceptions and finitely many initial choices leaves a term contradicting continuity at the added point. Density extends the upper bound to the whole space; applying the argument to the negative function gives a lower bound. The value page applies the general theorem to the chosen family.
- **Countable compactness:** the added-point set is infinite, closed and discrete. Its hypothetical countable compactness contradicts the proved finiteness theorem for countably compact discrete spaces, used through the general P-space theorem. No compactness assumption on the whole space is used in this obstruction.
- **Scatteredness:** any subset containing a natural point has an isolated point. A subset of added points is discrete, so every nonempty such subset has an isolated point.
- **Countable metacompactness:** the general T1 closed-discrete-remainder theorem applies; the complement of the added points is countable. This assertion does not rely on pseudocompactness or maximality.
- **Failure of countable paracompactness:** the existing closed discrete subspace obstruction applies to the separable space and its continuum-sized added-point set. The cardinality hypothesis is supplied by the binary-branch seed, not by infinitude alone.
- **Cardinality:** the binary-sequence injection gives the lower bound; the carrier injects into the sum of the naturals and their power set for the upper bound. Both are verified in `MADPsiSpace.cardinality_continuum`.
- **Derived properties:** normality and realcompactness fail by the existing pseudocompactness implications and failure of countable compactness. These values are derived and are not stored. The nonempty side condition has the explicit natural point zero as a witness.

Eleven direct value records settle all 57 main properties by the database's existing implications. The full signature was compared with all 216 pre-existing spaces in this worktree; none agrees on all 57 properties. This is a comparison with that database, not a claim of mathematical novelty.

## Verification

The four permanent modules compile without warnings. The staged content validator reports every main property settled. The real generator ran on a scratch copy containing the new space and three theorem pages, and the generated Lean content check compiled. The full clean build, lint, Python and strict-site results are recorded in the execution ledger after the checkpoint checks finish.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
