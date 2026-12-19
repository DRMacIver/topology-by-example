---
value: false
status: lean
lean: TopologyByExample.CompatibleColours.not_submetacompact
---
Take the open cover by sets containing at most one $x_i$. It
includes all isolated singletons and every $N(i,\emptyset)$.
Given a sequence of open refinements, for each $n$ and $i$ take
a member $V_{n,i}$ of the $n$th refinement containing $x_i$.
Choose a finite $F_{n,i}$ with $N(i,F_{n,i})\subseteq V_{n,i}$.

Apply [compatibility](results/compatibility.md) to
$T_i=\bigcup_n F_{n,i}$. There is a countably infinite $M\subseteq I$
such that the prescription $p(c)=c(i)$ for $i\in M$, $c\in T_i$
is well defined. Its domain $\bigcup_{i\in M}T_i$ is countable.
The point $d_{M,p}$ lies in every $V_{n,i}$ with $i\in M$.
For fixed $n$ these are distinct, so the point belongs to infinitely
many members of every refinement in the sequence. $\blacksquare$
