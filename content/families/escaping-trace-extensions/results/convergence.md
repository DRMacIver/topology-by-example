---
name: 'Limits of the integer sets'
order: 6
status: lean
lean: TopologyByExample.EscapingTraces.Data.support_converges
---
## Statement

If $F_i$ is infinite, its increasing enumeration converges in $Y$.

## Proof

If $p_i$ converges to $x\in X$, every basic neighbourhood $B$
of $x$ in $X$ belongs to $p_i$. All sufficiently large integers
of $F_i$ then belong to $A_B$, and hence to any fixed $P(B,k)$.
If $p_i$ has no limit in $X$, use the tails at $z_i$. $\blacksquare$
