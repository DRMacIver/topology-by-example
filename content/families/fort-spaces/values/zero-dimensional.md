---
property: zero-dimensional
value: true
status: lean
lean: TopologyByExample.FortSpaces.zeroDimensionalSpace
---
We show that the clopen sets form a base. Every subset of $X$ is open. A finite subset
$F$ of $X$ is also closed, since its complement contains $\infty$ and has finite
complement $F$. So every singleton $\{x\}$, $x \in X$, is clopen, and so is the
complement $\{\infty\} \cup (X \setminus F)$ of every finite set $F \subseteq X$.

Let $W$ be open and $p \in W$. If $p \in X$, the clopen set $\{p\}$ contains $p$ and
lies in $W$. If $p = \infty$, the complement of $W$ is a finite set $F \subseteq X$, and
$W = \{\infty\} \cup (X \setminus F)$ is itself clopen. $\blacksquare$
