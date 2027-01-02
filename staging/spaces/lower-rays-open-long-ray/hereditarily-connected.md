---
value: true
status: lean
lean: TopologyByExample.LowerLongRay.hereditarilyConnectedSpace
---
Any two lower sets $U,V$ of a linear order are comparable by inclusion. Indeed, if $x\in U\setminus V$,
then every $y\in V$ satisfies $y<x$, since $x\le y$ would put $x$ into $V$. So $V\subseteq U$.

Let $A\subseteq M$. The open subsets of $A$ are traces of lower sets, so they also form a chain under
inclusion. Two disjoint members of a chain cannot both be nonempty, so $A$ is not the union of two
disjoint nonempty relatively open sets. $\blacksquare$
