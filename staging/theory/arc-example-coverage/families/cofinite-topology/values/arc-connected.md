---
property: arc-connected
value: true
when: [continuum]
status: lean
lean: TopologyByExample.ArcExampleCoverage.cofinite_arc
---
Removing finitely many points from a set of cardinality at least $\mathfrak c$ leaves at least $\mathfrak c$ points. For distinct $x,y$, choose an injection from $[0,1]$ into the complement of $\{x,y\}$, then change its values at $0$ and $1$ to $x$ and $y$. It remains injective. Every injective map from a T₁ space into a cofinite space is continuous, so this gives the required arc. $\blacksquare$
