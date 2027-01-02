---
value: false
status: lean
lean: TopologyByExample.UltrafilterReals.not_compactOpenHomeoGroup
---
We show that inversion is not continuous at the identity. Let $J$ be a countable infinite set and $x\notin J$. The set
$U=X\setminus J$ is an open set that contains $x$, so
$$
N=\{h:h(x)\in U\}
$$
is a neighbourhood of the identity in the compact-open topology.

For distinct points $y,z$ other than $x$ let $h_{y,z}$ be the permutation with
$$
x\mapsto z,\qquad z\mapsto y,\qquad y\mapsto x
$$
that fixes all other points. It [is a homeomorphism](index.md). Its inverse maps $x$ to $y$.

*Every neighbourhood of the identity contains some $h_{y,z}$ with $y\in J$.* Let $K_1,\dots,K_n$ be compact sets and
$V_1,\dots,V_n$ open sets with $K_i\subseteq V_i$. Sets with $K_i=\varnothing$ impose no condition, so we may assume that all $K_i$ are
nonempty. By [anticompactness](anticompact.md) the set $K=K_1\cup\dots\cup K_n$ is finite. Choose
$y\in J\setminus K$. The sets $V_i$ belong to $p$, so their intersection is uncountable, and we can choose
$z\in V_1\cap\dots\cap V_n$ outside $K\cup\{x,y\}$. Let $w\in K_i$. If $w=x$, then $h_{y,z}(w)=z\in V_i$. Otherwise $w$ is none
of $x,y,z$, and $h_{y,z}(w)=w\in V_i$. So $h_{y,z}(K_i)\subseteq V_i$ for all $i$.

If inversion were continuous, then some neighbourhood of the identity would consist of homeomorphisms whose inverse belongs to
$N$. But $h_{y,z}^{-1}(x)=y\notin U$ for $y\in J$. $\blacksquare$
