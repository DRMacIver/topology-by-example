---
name: 'Using a clopen subfamily of the base'
order: 33
status: lean
lean: TopologyByExample.EscapingTraces.Data.zero_dimensional
---
## Statement

If the clopen members of $\mathcal B$ form a base for $X$, then
$Y$ is [zero-dimensional](../../../properties/zero-dimensional.md).

## Proof

Given $x\in X$ in $P(B,k)$, choose clopen $C\in\mathcal B$
with $x\in C\subseteq B$. The [closure formula](closure.md) makes
each $P(C,m)$ clopen, and for large $m$ it lies in $P(B,k)$.
The [tails](tails.md) and the integer singletons are also clopen. $\blacksquare$
