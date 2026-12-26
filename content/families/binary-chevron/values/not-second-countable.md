---
property: second-countable
value: false
when: [single, countable, long]
status: lean
lean: TopologyByExample.BinaryChevron.not_secondCountable
---
Fix $i$ with infinitely many predecessors. Let $x$ vary over the
uncountably many nodes whose domain is exactly the set of predecessors
of $i$. From a countable base choose $B_x$ and then a finite $F_x$ with
$$
x\in N(x,F_x)\subseteq B_x\subseteq E(x).
$$
There are only countably many choices for the triple
$(B_x,F_x,x|_{F_x})$, since $I$ is countable.

Take distinct $x,y$ with the same triple. A full branch extending $x$
passes every single-bit test of $y$ at $F_y$. It cannot extend $y$,
so it belongs to $N(y,F_y)\subseteq B_y=B_x$. But it strictly extends
$x$, contradicting $B_x\subseteq E(x)$. $\blacksquare$
