---
name: "Density under local separability"
kind: general
concerns: {properties: [locally-separable, separable, weakly-lindelof]}
status: lean
lean: TopologyByExample.Cardinals.density_le_weakLindelofDegree
---
## Statement

If $X$ is [locally separable](../properties/locally-separable.md), then its density is at most its weak Lindelöf degree.
With both cardinals taken to be at least $\aleph_0$, the inequality is $d(X)\leq wL(X)$.

## Proof

Take a separable neighbourhood of each point. Among their interiors
choose at most $wL(X)$ with dense union. Choose a countable dense
subset of each corresponding neighbourhood. The union of the chosen
sets has cardinality at most $wL(X)$. Its closure contains every
selected neighbourhood, so the union is dense in $X$. $\blacksquare$
