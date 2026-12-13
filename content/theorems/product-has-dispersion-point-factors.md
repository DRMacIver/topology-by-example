---
name: Products reflect having a dispersion point
kind: transfer
operator: product
clauses:
  - [~result.has-dispersion-point, arg1.has-dispersion-point]
  - [~result.has-dispersion-point, arg2.has-dispersion-point]
status: lean
lean: TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_left
lean_proof: "⟨fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_left X Y _ _ h, fun h ↦ @TopologyByExample.CoreProductTransfers.hasDispersionPoint_of_prod_right X Y _ _ h⟩"
---
## Statement

If $X \times Y$ [has a dispersion point](../properties/has-dispersion-point.md), then both $X$ and $Y$ have dispersion points.

## Proof

Let $(p, q)$ be a dispersion point of $X \times Y$. In particular, $X$ and $Y$ are nonempty, and since $X \times Y$ is connected, $X$ is connected by [the theorem on connectedness of products](product-connected.md). Let $C \subseteq X \setminus \{p\}$ be connected. Then $C \times \{q\}$ is a connected subset of $(X \times Y) \setminus \{(p, q)\}$, so $C \times \{q\}$ has at most one point, and hence $C$ has at most one point. Thus $p$ is a dispersion point of $X$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$. $\blacksquare$
