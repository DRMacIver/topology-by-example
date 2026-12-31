---
name: Biconnected $k_1$-Hausdorff spaces are punctiform
kind: implication
hypotheses: [k1-hausdorff, biconnected]
conclusion: punctiform
status: lean
lean: TopologyByExample.CompactTests.KOneHausdorff.punctiform_of_biconnected
---
## Statement

Every [biconnected](../properties/biconnected.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space is
[punctiform](../properties/punctiform.md).

## Proof

Let $K$ be a compact connected subspace. It is itself biconnected.
Indeed, a partition of $K$ into two connected sets each with at least
two points would give two such
[disjoint connected subsets of the ambient space](disjoint-connected-subsets-of-biconnected.md),
which is impossible. Since $K$ is also Hausdorff, it has
[at most one point](compact-t2-biconnected-implies-subsingleton.md).
$\blacksquare$
