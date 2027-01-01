---
value: true
status: lean
lean: TopologyByExample.RealEndExtension.firstCountable
---
Every $A\subseteq\mathbb R$ has a countable cofinal subset $D$.
If $A$ has a greatest element, use that element alone. Otherwise
the rays $(-\infty,a)$ for $a\in A$ cover $A$ in the usual topology
of the line. Since $A$ is second countable in that topology, take
a countable subcover and let $D$ be its set of endpoints.

The neighbourhoods $U(A,d)$ for $d\in D$, together with the whole
space, form a countable local base at $A$. Indeed, for every $a\in A$
there is $d\in D$ with $d\ge a$, and $U(A,d)\subseteq U(A,a)$.
$\blacksquare$
