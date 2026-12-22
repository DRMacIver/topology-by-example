---
value: true
status: lean
lean: TopologyByExample.UltrafilterCollapse.coherentSpace
---
We apply the theorem on [compact sets described by closed limits of isolated
points](../../theorems/isolated-points-closed-limits-compact-sets.md) with $D=A\cup B$. The set $X\setminus D$ is
finite, so its subsets are compact.

*Limits.* Let $T\subseteq A\cup B$ be infinite. If $T\cap A$ is infinite, choose $G\in\mathcal U$ such that
$T'=\{a_n\in T:n\notin G\}$ is infinite. Every open set containing $q$ contains almost all of $T'$. The set
$T'\cup\{q\}$ is closed, since its complement contains $B$ and all $a_n$ with $n\in G$. So $q$ is a closed limit of
$T'$. If $T\cap A$ is finite, then $T\cap B$ is infinite, every open set containing $p$ contains almost all of it, and
$(T\cap B)\cup\{p\}$ is closed, since its complement contains $A$. So $p$ is a closed limit of $T\cap B$.

Hence $X$ is coherent. $\blacksquare$
