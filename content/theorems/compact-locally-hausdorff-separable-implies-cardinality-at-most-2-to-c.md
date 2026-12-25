---
name: Compact locally Hausdorff separable spaces have cardinality at most 2ᶜ
kind: implication
hypotheses: [compact, locally-hausdorff, separable]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.card_le_two_pow_continuum_of_compact_of_locallyHausdorff_of_separable
---
## Statement

Every [compact](../properties/compact.md), [locally Hausdorff](../properties/locally-hausdorff.md), [separable](../properties/separable.md) space has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Let $D$ be a countable dense subset of $X$. Cover $X$ by finitely many open Hausdorff subspaces $U_1, \dots, U_k$. In each $U_i$, the trace $D \cap U_i$ is countable and dense in $U_i$, and distinct points of $U_i$ have distinct neighbourhood-filter traces on $D \cap U_i$ by Hausdorffness. Since there are at most $2^{2^{\aleph_0}} = 2^{\mathfrak{c}}$ filters on a countable set, each $U_i$ has cardinality at most $2^{\mathfrak{c}}$, and hence so does their finite union $X$. $\blacksquare$
