---
name: Nondegenerate indecomposable continua are not locally connected
kind: general
status: lean
lean: TopologyByExample.IndecomposableSpace.not_locallyConnectedSpace
references:
- source: nadler-continuum-theory
  locator: 6.18–6.19, pp. 96–97
---
## Statement

A nondegenerate compact connected [Hausdorff](../properties/t2.md)
indecomposable space is not [locally connected](../properties/locally-connected.md).

## Proof

Choose distinct points $x, y \in X$. Because $X$ is compact Hausdorff (hence
regular), there is a closed neighbourhood $F$ of $x$ missing $y$. If $X$ were
locally connected, $F$ would contain a connected open neighbourhood $V$ of $x$.
Then $\overline{V}$ would be a compact connected subset (closed in the compact
space $X$) that is proper (since $\overline{V} \subseteq F$ misses $y$) and has
nonempty interior (containing $V$), contradicting the
[nowhere density of proper subcontinua](indecomposable-subcontinua-nowhere-dense.md).
$\blacksquare$
