---
property: locally-arc-connected
value: true
when: [continuum]
status: lean
lean: TopologyByExample.ArcExampleCoverage.cofinite_local
---
Every nonempty open set has finite complement. Removing its complement and two distinct prescribed endpoints still leaves at least $\mathfrak c$ points, so an injection of $[0,1]$ can be chosen inside the open set with those endpoints. The injection is continuous for the cofinite topology. Thus every nonempty open set is arc connected, and the open sets themselves provide the required neighbourhood basis. $\blacksquare$
