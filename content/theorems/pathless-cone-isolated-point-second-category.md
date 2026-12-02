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

Let $p$ be an isolated point of $X$. The map $t\mapsto(p,t)$ is an open
embedding of $K\setminus\{0_K\}$ into the cone, since $\{p\}\times U$ is open in
the cylinder for every open $U$. The space $K\setminus\{0_K\}$ is an open
subspace of the compact Hausdorff space $K$, so it is locally compact and
Hausdorff, hence a nonempty Baire space, and it is not meagre in itself.

The preimage of a nowhere dense set under a continuous open map is nowhere
dense. So if the cone were a countable union of nowhere dense sets, their
preimages would show that $K\setminus\{0_K\}$ is meagre in itself.
$\blacksquare$
