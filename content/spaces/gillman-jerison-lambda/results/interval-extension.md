---
name: Interval-valued extension from the naturals
status: lean
lean: TopologyByExample.GillmanJerisonLambda.exists_natural_interval_extension
---
## Statement

Every function $f:\mathbb N\to[0,1]$ extends to a continuous function $\Lambda\to[0,1]$.

## Proof

Extend $f$ to the real line by the interval-valued Tietze theorem. Extend that map to $\beta\mathbb R$, using compactness of $[0,1]$, and restrict to Λ. $\blacksquare$
