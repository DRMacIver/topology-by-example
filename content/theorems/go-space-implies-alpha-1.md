---
name: 'Every GO-space has property $\alpha_1$'
kind: implication
hypotheses: [go-space]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.of_go
---
## Statement

Every GO-space has property $\alpha_1$.

## Proof

Let $x\in X$ and let $S$ be the union of countably many countably infinite sets converging to $x$.
The traces on $S$ of neighbourhoods of $x$ have a countable base. Indeed, fix a convex
neighbourhood $U$ of $x$. If $S\cap U$ contains a point below $x$, take such a point $a$.
Otherwise put $a=x$. Similarly choose $b$ above $x$, or use $x$. Then $[a,b]\cap S$ lies in $U$.
It contains a neighbourhood trace. On the left, if $a<x$, use a convex neighbourhood of $x$
omitting $a$, which exists by the $T_1$ axiom. If $a=x$, the trace of $U$ itself is bounded below
by $a$. Treat the right endpoint in the same way. Only countably many endpoint pairs are possible.

Take a decreasing base of traces $V_n$. From the $n$th set keep its intersection with $V_n$,
discarding only finitely many points. The union of the retained sets converges to $x$, since only
the first $n$ can contribute points outside $V_n$, and each contributes finitely many. $\blacksquare$
