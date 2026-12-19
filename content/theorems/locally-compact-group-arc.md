---
name: Locally compact Hausdorff groups with a nontrivial connected component contain an arc
kind: general
status: lean
lean: TopologyByExample.LocalGroup.exists_arc
concerns:
  properties: [locally-compact, t2, admits-topological-group-structure, totally-disconnected]
---
## Statement

If a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) topological group $G$ is
[not totally disconnected](../properties/totally-disconnected.md),
there is an embedding $f:[0,1]\to G$ with closed image and $f(0)=1$.

## Proof

If some compact subgroup is not totally disconnected, the
[arc theorem for compact groups](compact-group-arc.md) gives an arc
in that subgroup starting at the identity. Otherwise
[rescaling powers](locally-compact-group-rescaled-powers.md) gives a
path from the identity to another point of $G$. This path
[contains an arc between its endpoints](hausdorff-path-contains-arc.md).
In either case the arc is compact and hence closed in $G$. $\blacksquare$
