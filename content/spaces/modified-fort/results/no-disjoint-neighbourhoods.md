---
name: The new points have no disjoint neighbourhoods
status: lean
lean: TopologyByExample.ModifiedFort.nonempty_inter_of_infty_mem
order: 2
---
## Statement

Let $N$ be an infinite set. In the modified Fort space on $N \cup \{\infty_1, \infty_2\}$, every
open set containing $\infty_1$ meets every open set containing $\infty_2$.

## Proof

Let $U$ and $V$ be open sets with $\infty_1 \in U$ and $\infty_2 \in V$. Each contains all but
finitely many points of $N$, so the points of $N$ missing from $U$ or from $V$ form a finite set.
Since $N$ is infinite, some point of $N$ lies in both $U$ and $V$. $\blacksquare$

So the space is not Hausdorff, although it is [T₁](../t1.md).
