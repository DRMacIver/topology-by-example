---
name: A lexicographic cone over a space with an isolated point is of second category
kind: transfer
operator: pathless-cone
clauses:
  - [~arg1.has-isolated-point, result.second-category]
lean: TopologyByExample.PathlessCone.not_isMeagre_univ_of_hasIsolatedPoint
lean_proof: fun h ↦ by let := h; exact TopologyByExample.PathlessCone.not_isMeagre_univ_of_hasIsolatedPoint
status: lean
---
## Statement

If $X$ has an isolated point, then the uniform cone with lexicographic height
over $X$ is of second category.

## Proof

Let $p$ be an isolated point of $X$. The map $t\mapsto(p,t)$ is continuous, injective and open, so it is an open
embedding of $K\setminus\{0_K\}$ into the cone: the set $\{p\}\times U$ is
open in the cylinder for every open $U\subseteq K\setminus\{0_K\}$, and the
cylinder is open in the cone.

The space $K\setminus\{0_K\}$ is an open subspace of the compact Hausdorff
space $K$, so it is locally compact and Hausdorff, and hence a Baire space. It is
nonempty, since it contains $1_K$, so it is
[of second category](baire-nonempty-implies-second-category.md), that is, not
meagre in itself.

Let $f$ denote this map. The preimage of a meagre set under a continuous open
map is meagre. Indeed, for a nowhere dense set $N$,
$$\operatorname{int}\overline{f^{-1}(N)}\subseteq\operatorname{int}f^{-1}(\overline N)\subseteq f^{-1}(\operatorname{int}\overline N)=\emptyset,$$
where the first inclusion is continuity and the second is openness of $f$; and
preimages commute with countable unions. If the cone were meagre in itself,
then $K\setminus\{0_K\}=f^{-1}(\text{cone})$ would be meagre in itself, which
is impossible. $\blacksquare$
