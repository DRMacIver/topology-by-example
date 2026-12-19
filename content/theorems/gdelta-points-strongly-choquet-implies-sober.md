---
name: Strongly Choquet spaces with Gδ points are sober
kind: implication
hypotheses: [gdelta-points, strongly-choquet]
conclusion: sober
status: lean
lean: TopologyByExample.StronglyChoquetSpace.sober_of_gdeltaPoints
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
space with [$G_\delta$ points](../properties/gdelta-points.md) is
[sober](../properties/sober.md).

## Proof

The points are [closed](gdelta-points-implies-t1.md), so all singleton
closures are $G_\delta$. The
[strong Choquet argument](gdelta-space-strongly-choquet-implies-quasi-sober.md)
uses the $G_\delta$ condition only for these closures. It shows that
each nonempty irreducible closed set is the closure of any of its
points, hence a singleton. $\blacksquare$
