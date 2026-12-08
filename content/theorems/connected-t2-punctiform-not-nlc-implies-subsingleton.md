---
name: Connected Hausdorff punctiform spaces that are not nowhere locally compact have at most one point
kind: implication
hypotheses:
- connected
- t2
- punctiform
- ~nowhere-locally-compact
conclusion: subsingleton
status: lean
lean: TopologyByExample.PolishSpaces.connected_t2_punctiform_not_nowhereLocallyCompact_subsingleton
---
## Statement

Every [connected](../properties/connected.md), [Hausdorff](../properties/t2.md), [punctiform](../properties/punctiform.md) space that is not [nowhere locally compact](../properties/nowhere-locally-compact.md) has [at most one point](../properties/subsingleton.md).

## Proof

Suppose a point $x$ has a compact neighbourhood $K$. Because the space is punctiform and Hausdorff, the connected component of $x$ in $K$ is $\{x\}$, which equals the intersection of all relatively clopen subsets of $K$ containing $x$. Compactness produces a clopen subset of $K$ contained in the interior of $K$, hence clopen in the whole space; connectedness then forces $K$ to be the whole space, making it compact and punctiform, hence a singleton. $\blacksquare$
