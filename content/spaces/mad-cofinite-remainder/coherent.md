---
value: true
status: lean
lean: TopologyByExample.MadCofinite.coherentSpace
---
We apply the theorem on [compact sets described by closed limits of isolated
points](../../theorems/isolated-points-closed-limits-compact-sets.md) with $D=\mathbb N$. Every subset of $P$ is
compact, since an open set containing a point of $P$ contains all but finitely many points of $P$.

Let $T\subseteq\mathbb N$ be infinite. By maximality there is $A\in\mathcal A$ such that $T\cap A$ is infinite. Every
open set containing $p_A$ contains all but finitely many elements of $T\cap A$. The set $(T\cap A)\cup\{p_A\}$ is
closed: its complement omits only one point of $P$, and if $B\ne A$ then it omits only finitely many elements of $B$,
since $A\cap B$ is finite. So $p_A$ is a closed limit of $T\cap A$. The theorem shows that $X$ is coherent.
$\blacksquare$
