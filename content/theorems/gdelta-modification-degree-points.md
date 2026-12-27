---
name: The modified Lindelöf degree for spaces with $G_\delta$ points
kind: general
concerns: {operators: [gdelta-modification], properties: [lindelof-gdelta-modification, gdelta-points]}
status: lean
lean: TopologyByExample.Cardinals.gdeltaLindelofDegree_of_gdeltaPoints
---
## Statement

If $X$ has [$G_\delta$ points](../properties/gdelta-points.md), the Lindelöf degree of its [$G_\delta$ modification](../operators/gdelta-modification.md)
equals $\max(\aleph_0,|X|)$.

## Proof

The [upper bound](gdelta-modification-degree-upper.md)
holds for every space. The modification is
[discrete](gdelta-modification-discrete.md), and the cover by
singletons requires $|X|$ members. The degree is at least
$\aleph_0$ by definition. $\blacksquare$
