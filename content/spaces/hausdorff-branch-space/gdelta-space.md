---
value: true
status: lean
lean: TopologyByExample.HausdorffBranchSpace.gDeltaSpace
---
Points are closed, so every countable set is a countable union of closed sets. The set of all ordinals in a cylinder $C_s$ is closed, because it is the intersection of the closed set $C_s$ with the complement of the open set of nodes.

Let $F$ be a closed set. We write its complement as a countable union of closed sets. There are countably many nodes outside $F$. Let $a\notin F$ be an ordinal. There is $m$ such that no ordinal $b\le a$ whose code extends $s=b_m(a)$ is in $F$. If no ordinal in $C_s$ is in $F$, then $a$ lies in the closed set of all ordinals in $C_s$, which is disjoint from $F$. Otherwise let $d$ be an ordinal of $F$ in $C_s$. Every ordinal $a$ in $C_s$ such that no ordinal $b\le a$ in $C_s$ is in $F$ satisfies $a<d$, so for this $s$ there are only countably many such $a$.

As there are countably many strings $s$, the complement of $F$ is the union of a countable set and countably many closed sets. $\blacksquare$
