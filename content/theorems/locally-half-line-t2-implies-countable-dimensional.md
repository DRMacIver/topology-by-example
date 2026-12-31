---
name: Hausdorff locally half-line spaces are countable-dimensional
kind: implication
hypotheses: [t2, locally-half-line]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.countableDimensional_of_locallyHalfLine_of_t2
---
## Statement

Every [Hausdorff](../properties/t2.md) space that is [locally a Euclidean half-line](../properties/locally-half-line.md) is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

By Zorn's lemma, choose a maximal pairwise disjoint family $\mathcal{F}$ of nonempty open subsets of $X$, each homeomorphic to the open interval $(0, 1)$. For each $U \in \mathcal{F}$, split $U$ via its chosen homeomorphism into the preimage of $(0, 1) \cap \mathbb{Q}$ and the preimage of $(0, 1) \setminus \mathbb{Q}$, and let $A_0$ and $A_1$ be the respective unions over $\mathcal{F}$. In each of $A_0$ and $A_1$, the sets $U \cap A_i$ form a pairwise disjoint clopen cover by subspaces embedding into $\mathbb{R}$ and missing a dense set (the irrationals for $A_0$, the rationals for $A_1$), so both $A_0$ and $A_1$ are zero-dimensional.

Let $A_2 = X \setminus \bigcup \mathcal{F}$. By maximality of $\mathcal{F}$, $A_2$ has empty interior (any nonempty open subset would contain a small open interval inside a half-line chart). Given $x \in A_2$ and an open neighbourhood $O$ of $x$, take a half-line chart at $x$ inside $O$ and use the empty interior of $A_2$ to pick endpoints outside $A_2$ on either available side of $x$. The corresponding closed interval image is compact and hence closed by Hausdorffness, while its intersection with $A_2$ equals the intersection with $A_2$ of the corresponding interval open in $[0, \infty)$ (namely $[0, b)$ if $x$ maps to $0$, or $(a, b)$ otherwise), because the chosen endpoints miss $A_2$. Thus $A_2$ has a clopen basis and is zero-dimensional, so $X = A_0 \cup A_1 \cup A_2$ is countable-dimensional. $\blacksquare$
