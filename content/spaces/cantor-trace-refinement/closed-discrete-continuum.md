---
value: true
status: lean
lean: TopologyByExample.CantorTraceRefinement.closedDiscreteContinuum
---
The complement of $D$ is closed. For each $x\notin D$, the set $D\cup\{x\}$
is open and meets this complement only at $x$.

Enumerate $D$ as $(d_n)_{n\in\mathbb N}$. To each binary sequence $b$ assign
the sequence $c$ with
$$
c(2n)=b(n),\qquad c(2n+1)=1-d_n(2n+1).
$$
The odd coordinates ensure that $c$ misses $D$, while the even coordinates
recover $b$. This injects a set of cardinality $\mathfrak c$ in the closed
discrete complement. $\blacksquare$
