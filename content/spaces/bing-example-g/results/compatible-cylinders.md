---
name: Infinitely many assigned cylinders have a common point
status: lean
lean: TopologyByExample.BingExampleG.infinite_cylinders
---
## Statement

For every assignment of a finite set of coordinates $F_r \subseteq P$ to each $r \in \mathbb{R}$, there is a point $y \in X$ belonging to the finite-coordinate cylinder $C(x_r, F_r)$ for infinitely many $r \in \mathbb{R}$.

## Proof

For each $n \in \mathbb{N}$, set $R_n = \{r \in \mathbb{R} : |F_r| = n\}$. Since $\mathbb{R} = \bigcup_{n \in \mathbb{N}} R_n$ is uncountable and a countable union of finite sets is countable, at least one set $R_n$ is infinite. On $R_n$, each $r$ prescribes the values $x_r(A) \in \{0, 1\}$ for $A \in F_r$, and $|F_r| = n$ has the common finite upper bound $n$. By the theorem on [infinitely many bounded finite binary specifications having a common extension](../../../theorems/infinite-compatible-binary-specifications.md), there is a point $y \in \{0, 1\}^P = X$ agreeing with $x_r$ on $F_r$ — that is, $y \in C(x_r, F_r)$ — for infinitely many $r \in R_n$. $\blacksquare$
