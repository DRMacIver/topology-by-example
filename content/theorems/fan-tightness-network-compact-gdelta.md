---
name: 'Countably compact sets are $G_\delta$ under a network test'
kind: general
concerns:
  properties: [weak-hausdorff, countable-fan-tightness, sigma-locally-finite-network, countably-compact, gdelta-points]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.gdelta
---
## Statement

Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and a [σ-locally finite network](../properties/sigma-locally-finite-network.md).
If every converging sequence with its limit is closed, then each
[countably compact](../properties/countably-compact.md) set $S\subseteq X$
is $G_\delta$.

## Proof

Use the [network test](shrinking-network-gdelta.md). For $x\notin S$
take decreasing sets $D_n$ eventually contained in each neighbourhood
of $x$. If each $\overline{D_n}$ meets $S$, choose
$y_n\in S\cap\overline{D_n}$. A cluster point in $S$ belongs to
every $\overline{D_n}$ since these closed sets decrease.
By the [closure test](fan-tightness-shrinking-closures.md) it equals $x$,
a contradiction. $\blacksquare$
