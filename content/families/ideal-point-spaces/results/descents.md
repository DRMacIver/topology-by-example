---
name: 'Simultaneous finite descents'
order: 18
status: lean
lean: TopologyByExample.IdealPoint.Ranked.Tree.branch_injective
---
## Statement

There are surjections $v_\alpha:\mathbb N\to[0,\alpha]$, one for each
countable ordinal $\alpha$, with the following property. Say that a finite string $s$
*codes a descent for* $\alpha$ if the values $v_\alpha(s(i))$
strictly decrease.

Let $Y\subseteq\omega_1$ be uncountable and choose
$t_\alpha\in\mathbb N^{\mathbb N}$ for $\alpha\in Y$.
There are $f,t\in\mathbb N^{\mathbb N}$ and distinct
$\alpha_k\in Y$ such that for each $k$ the prefix $f|_k$ codes
a descent for $\alpha_k$ and $t_{\alpha_k}|_k=t|_k$.

## Proof

Any choice of surjections will do. Start with height $\alpha+1$ at $\alpha$. After each step the
height is the last value of the descent. Keep the heights unbounded
among the indices realising both prefixes chosen so far.

Some next digit for $f$ makes a strict decrease while keeping
the new heights unbounded among the surviving indices. Indeed,
every ordinal below the current height is available, and countably
many bounded sets of countable ordinals have bounded union.
Partition the survivors by the next digit of $t_\alpha$. The same
argument allows us to choose this digit too. At step $k$ choose
a fresh $\alpha_k$ realising the two prefixes of length $k$. $\blacksquare$
