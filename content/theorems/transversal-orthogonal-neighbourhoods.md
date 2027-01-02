---
name: 'Unions over shrinking neighbourhoods stay in the orthogonal'
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Mixed.insert_union_mem
---
## Statement

Let $\mathcal J$ be a family of subsets of a set $D$ and let
$p\colon D\to 2^{\mathbb N}$ map $D$ into
[Cantor space](../spaces/cantor-set/index.md). Suppose $q$ is
outside the [colour](transversal-separated-colours.md)
$C_p(\mathcal J)$. In other words, for each $A\in\mathcal J$
some neighbourhood of $q$ has only finitely many preimages in $A$.

Take a decreasing neighbourhood base $(V_m)_{m\in\mathbb N}$ at
$q$. If $B_m$ belongs to the
[orthogonal](transversal-orthogonal-ideal.md) $\mathcal J^\perp$
and $B_m\subseteq p^{-1}[V_m]$ for each $m$, then for any $d\in D$,
$$
 \{d\}\cup\bigcup_m B_m\in\mathcal J^\perp.
$$

## Proof

Fix $A\in\mathcal J$. Choose $n$ so that
$A\cap p^{-1}[V_n]$ is finite. Then
$$
 A\cap\left(\{d\}\cup\bigcup_m B_m\right)
 \subseteq
 \{d\}\cup\bigcup_{m<n}(A\cap B_m)\cup(A\cap p^{-1}[V_n]).
$$
The last term accounts for the whole tail, since $V_m\subseteq V_n$
for $m\ge n$. Each of the finitely many earlier intersections is
finite by orthogonality. $\blacksquare$
