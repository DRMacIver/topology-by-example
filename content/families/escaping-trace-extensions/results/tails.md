---
name: 'Clopen tails'
order: 4
status: lean
lean: TopologyByExample.EscapingTraces.Data.tail_clopen
---
## Statement

Every $T(i,k)$ is clopen.

## Proof

The tail is open by definition. An integer outside it is isolated,
and $z_j$ for $j\ne i$ has a tail disjoint from it since
$F_i\cap F_j$ is finite. Given $x\in X$, some basic neighbourhood
$B$ of $x$ is absent from $p_i$, since $p_i$ does not converge to $x$.
Only finitely many integers then belong to both $A_B$ and $F_i$.
A late enough $P(B,m)$ misses $T(i,k)$. $\blacksquare$
