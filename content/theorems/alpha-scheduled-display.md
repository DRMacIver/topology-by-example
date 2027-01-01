---
name: 'The standard fibres display all three prescribed ideals'
kind: general
status: lean
lean: TopologyByExample.Alpha.Triple.Scheduled.Solution.displays
---
## Statement

Let $B\subseteq H\subseteq T$ be [ideals](transversal-single-ideal.md)
on $\mathbb N$, allowing full ideals. Take a free P-point
ultrafilter $p$ on $\mathbb N$ and a family $\mathcal J$ of
subsets of $\mathbb N^2$ satisfying the
[three conditions on $K=\mathcal J^\perp$](alpha-scheduled-matrix.md).
In the [topology defined by $K$](alpha-scheduled-traces.md)
the corner $o=(0,0)$ [displays $(B,H,T)$](alpha-triple-tests.md).

## Proof

The standard fibres $R_i=\{i\}\times\mathbb N$ are pairwise
disjoint infinite members of $K$, so form a converging array at
$o$. Every set converging to $o$ is [allowed](alpha-scheduled-selections.md).
Its cofinite sections belong to $p$ since $p$ is free. Consequently
the indices of cofinite, infinite and nonempty sections belong
respectively to $B,H,T$. This proves the three upper bounds.

*The cofinite ideal.* Given $L\in B$, the set $L\times\mathbb N$
is allowed since all three label sets equal $L$. It contains every
$R_i$ with $i\in L$. By the [trace criterion](alpha-scheduled-traces.md)
one converging set contains all but finitely many points of each
of those fibres.

*The infinite-intersection ideal.* Given $L\in H$, choose an
infinite $W\subseteq\mathbb N$ outside $p$ by splitting $\mathbb N$
into two infinite parts. The sections of $L\times W$ are all
outside $p$, and the sets of infinite and nonempty sections both
equal $L$. Thus $L\times W$ is allowed. The same criterion gives
a single converging set meeting every $R_i$ with $i\in L$ infinitely.

*The hit ideal.* For finite $L\in T$ take the union of the finitely
many fibres in question. It belongs to $K$, also when $L$ is empty.
For infinite $L\in T$ enumerate $L$ without repetitions by $g$.
The sequence $s_n=R_{g(n)}$ consists of infinite members of $K$.
The third condition on $K$ gives a set in $K$ satisfying
[$Q_T$](alpha-scheduled-selections.md), hence meeting every $s_n$.
In either case one set converging to $o$ meets all the requested
fibres. $\blacksquare$
