---
name: 'Weak Hausdorffness from closed sequences and $G_\delta$ points'
kind: general
concerns:
  properties: [weak-hausdorff, gdelta-points, countable-fan-tightness]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.weak
---
## Statement

Suppose $X$ has [countable fan tightness](../properties/countable-fan-tightness.md)
and [$G_\delta$ points](../properties/gdelta-points.md). If the range of
each converging sequence with its limit is closed, then $X$ is
[weak Hausdorff](../properties/weak-hausdorff.md).

## Proof

Let $f:K\to X$ be continuous with $K$ compact Hausdorff. We show
that its graph is closed. Let $(t,x)$ belong to the closure of the graph.

Write $\{f(t)\}=\bigcap_i U_i$ for open sets $U_i$. By regularity
choose closed neighbourhoods $C_i$ of $t$ inside $f^{-1}(U_i)$.
Put $D_n=f[\bigcap_{i\le n}C_i]$. Every neighbourhood of $x$
meets $D_n$ by the graph closure assumption.

For any open neighbourhood $V$ of $f(t)$, the compact set
$K\setminus f^{-1}(V)$ is covered by the complements of the $C_i$.
Taking a finite subcover shows $D_n\subseteq V$ for all sufficiently
large $n$. The [closure test](fan-tightness-shrinking-closures.md)
gives $x=f(t)$.

Projecting the closed graph onto $X$ gives a closed set because
$K$ is compact. This set is the image of $f$. $\blacksquare$
