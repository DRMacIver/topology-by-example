---
name: Contracting a wedge with a group summand
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.contractible, ~arg2.contractible, ~arg2.admits-topological-group-structure, result.contractible]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.contractible, ~arg2.contractible, ~arg1.admits-topological-group-structure, result.contractible]
status: lean
lean: TopologyByExample.ClosedPointWedge.contractible_of_group_right
lean_proof: "⟨fun hX hY h1 h2 hg ↦ by let := hX; let := hY; let := h1; let := h2; let := hg; exact TopologyByExample.ClosedPointWedge.contractible_of_group_right, fun hX hY h1 h2 hg ↦ by let := hX; let := hY; let := h1; let := h2; let := hg; exact TopologyByExample.ClosedPointWedge.contractible_of_group_left⟩"
---
## Statement

Let $X$ and $Y$ be [contractible](../properties/contractible.md) spaces
each [having a closed point](../properties/has-closed-point.md). If
either [admits a topological group structure](../properties/admits-topological-group-structure.md),
then the [closed-point wedge](../operators/wedge.md) $X\vee Y$ is contractible.

## Proof

Suppose $Y$ carries the group structure and let $b$ be its basepoint.
Start with any contraction $F_t$ of $Y$ and set
$$
G_t(y)=F_t(y)F_t(b)^{-1}b.
$$
Then $G_0$ is the identity, $G_1$ is constant at $b$ and $G_t(b)=b$
for every $t$. This last equality allows us to extend the deformation by
the identity on $X$. Indeed, the two continuous maps from the summands
to the space of paths agree at the basepoints, so they descend to the
wedge. Evaluating at time $t$ gives a continuous homotopy because the
time interval is locally compact Hausdorff. At its end the image lies
in $X$, which we can now contract. The same argument works with the
summands interchanged. $\blacksquare$
