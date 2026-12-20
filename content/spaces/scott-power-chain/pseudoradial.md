---
value: true
status: lean
lean: TopologyByExample.ScottPowerChain.pseudoradial
---
Let $A\subseteq X$ be radially closed. Both traces are radially closed
because convergence in either subspace implies convergence in $X$.
The trace on $K$ is closed there since
[$K$ is pseudoradial](../sierpinski-continuum-power/pseudoradial.md).
The trace on $T$ is closed there since every point of $T$ has a countable
neighbourhood base of rays, so ordinary sequences suffice to test closure.

If $A$ meets $T$, a constant sequence at a point of $A\cap T$ converges
to every point of $K$. Then $K\subseteq A$. Thus $X\setminus A$ has
open traces on both pieces and contains $T$ whenever it meets $K$.
It is open. $\blacksquare$
