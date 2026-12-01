---
name: Regular normal spaces with a σ-locally finite base are perfectly normal
kind: implication
hypotheses: [regular, normal, sigma-locally-finite-base]
conclusion: perfectly-normal
status: lean
lean: TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [regular](../properties/regular.md), [normal](../properties/normal.md)
space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [perfectly normal](../properties/perfectly-normal.md).

## Proof

Write the base as a countable union of locally finite families $\mathcal B_n$.
Let $F$ be a closed set. For each $n$, let $K_n$ be the union of the closures
of all $B\in\mathcal B_n$ for which $\overline B$ misses $F$. The closures
of a locally finite family are locally finite, so $K_n$ is closed. It is
disjoint from $F$.

If $x\notin F$, regularity gives an open neighbourhood of $x$ whose closure
misses $F$. This neighbourhood contains a basis set $B$ with $x\in B$. For
the family $\mathcal B_n$ containing $B$, one has $x\in B\subseteq K_n$.
Thus $F=\bigcap_n(X\setminus K_n)$ is a countable intersection of open
sets. Since the space is normal, it is perfectly normal. $\blacksquare$
