---
property: zero-dimensional
value: true
status: lean
lean: TopologyByExample.Fortissimo.zeroDimensionalSpace
---
We show that the clopen sets form a base. Every set $C$ containing $p$ is closed, since its
complement lies in $X$ and so is open. For $x \in X$ the singleton $\{x\}$ is open, and it is
closed, since its complement contains $p$ and has the countable complement $\{x\}$.

Let $W$ be open and $z \in W$. If $z \in X$, the clopen set $\{z\}$ contains $z$ and lies in $W$.
If $z = p$, then $W$ is open and contains $p$, so it is closed as well, and $W$ itself is a
clopen set containing $z$ and lying in $W$. $\blacksquare$
