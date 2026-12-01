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

A nondegenerate compact connected Hausdorff indecomposable space is not
locally connected.

## Proof

Choose distinct points $x,y$. Regularity gives a closed neighbourhood
$F$ of $x$ missing $y$. If the space were locally connected, it would
contain a connected open neighbourhood $V$ of $x$ with $V\subseteq F$.
Then $\overline V$ would be a proper subcontinuum with nonempty interior,
contradicting the
[nowhere density of proper subcontinua](indecomposable-subcontinua-nowhere-dense.md).
$\blacksquare$
