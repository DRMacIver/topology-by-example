---
name: Separating ultrafilters on a countable set through a given point
kind: general
concerns:
  properties: []
  spaces: [stone-cech-remainder]
status: lean
lean: TopologyByExample.Watson.split_at
---
## Statement

For each $y\in X$ let $p_y,q_y$ be [weak $P$-points](weak-p-point-projection.md) in the remainder
of the discrete set $X$. Suppose $p_y\ne q_z$ for all $y,z$ and that
each $y$ has a countable $K_y\in p_y\cap q_y$. For every $x\in X$
there are a countable $L$ containing $x$ and disjoint $A,B\subseteq
L\setminus\{x\}$ such that $A\in p_y$ and $B\in q_y$ for all $y\in L$.

## Proof

Starting at $\{x\}$ repeatedly adjoin every $K_y$ for $y$ already present.
The union $L$ after countably many steps is countable and contains each
$K_y$ for $y\in L$. [Separate the two countable images](weak-p-point-separation.md)
by a set and its complement, then intersect both with $L\setminus\{x\}$.
Each ultrafilter contains $L$ since $K_y\subseteq L$, and freeness
allows us to remove $x$. $\blacksquare$
