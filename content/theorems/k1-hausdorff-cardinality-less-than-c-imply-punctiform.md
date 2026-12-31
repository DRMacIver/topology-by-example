---
name: '$k_1$-Hausdorff spaces of size less than the continuum are punctiform'
kind: implication
hypotheses: [k1-hausdorff, cardinality-less-than-c]
conclusion: punctiform
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.punctiform_of_small
---
## Statement

Every [$k_1$-Hausdorff](../properties/k1-hausdorff.md) space of
[cardinality less than the continuum](../properties/cardinality-less-than-c.md)
is [punctiform](../properties/punctiform.md).

## Proof

A compact connected subspace $K$ is Hausdorff and has fewer than
$\mathfrak c$ points. Hence it is
[punctiform](t2-cardinality-less-than-c-implies-punctiform.md).
Since $K$ is a compact connected subset of itself, it has at most
one point. $\blacksquare$
