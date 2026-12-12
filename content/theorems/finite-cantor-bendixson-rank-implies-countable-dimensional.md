---
name: Spaces of finite Cantor–Bendixson rank are countable-dimensional
kind: implication
hypotheses: [finite-cantor-bendixson-rank]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.countableDimensionalSpace_of_finiteCantorBendixsonRank
---
## Statement

Every space of
[finite Cantor–Bendixson rank](../properties/finite-cantor-bendixson-rank.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The layer $X^{(n)}\setminus X^{(n+1)}$ consists of the isolated points
of $X^{(n)}$. In the layer itself every singleton is therefore open,
so the layer is discrete and hence
[zero-dimensional](discrete-implies-zero-dimensional.md).
Since some derivative is empty, the layers cover $X$ and only finitely
many of them can be nonempty. $\blacksquare$
