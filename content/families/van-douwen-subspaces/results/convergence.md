---
name: Cofinite convergence along branches
order: 8
status: lean
lean: TopologyByExample.VanDouwen.converges_iff_avoids
---
## Statement

For $x\in X$ and $T\subseteq X$, every neighbourhood of $x$ contains
all but finitely many points of $T$ if and only if $T\cap A$ is
finite for every $A\in\mathcal A$ with $L(A)\ne x$.

## Proof

*Finite intersections give convergence.* Each subbasic closed set
missing $x$ is contained in some $P_A$ with $L(A)\ne x$. It meets
$T$ in a finite set. The complement of any neighbourhood of $x$
is covered by finitely many such sets.

*Convergence gives finite intersections.* For each branch $A$ with
$L(A)\ne x$, $P_A\setminus\{x\}$ is subbasic closed. Its complement is a
neighbourhood of $x$, so $T$ meets $P_A\setminus\{x\}$ in a finite set.
Adding $x$ back gives the conclusion. $\blacksquare$
