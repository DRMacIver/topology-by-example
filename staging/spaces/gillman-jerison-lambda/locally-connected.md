---
value: false
status: lean
lean: TopologyByExample.GillmanJerisonLambda.not_locallyConnectedSpace
---
## Proof

The closed real sets $A=\mathbb Z+\tfrac12$ and $B=\mathbb Z$ have disjoint Stone–Čech hulls. The unbounded set $A$ has a nonreal hull point $p$, and its hull is retained in Λ because $A$ avoids $\mathbb N$. The complement of the hull of $B$ is an open neighbourhood $W$ of $p$ in Λ.

A connected open neighbourhood $V$ of $p$ inside $W$ would meet the dense real line, say at $x$. The consecutive integers surrounding $x$ are excluded from $V$. Their closed real interval has compact, hence closed, image in Λ, and its interior has open image. These two endpoints therefore separate that interior from its exterior within $V$. Connectedness forces $V$ to lie in the bounded real interval, contradicting $p\in V$. $\blacksquare$
