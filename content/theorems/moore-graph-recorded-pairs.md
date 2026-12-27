---
name: 'Recording separation of two sets'
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.MooreGraphs.LocalBases.across_iff
---
## Statement

In the [graph recording local bases](moore-graph-recording.md),
disjoint $S,T\subseteq D$ have disjoint stars across them if
and only if $S$ and $T$ have disjoint open neighbourhoods in $X$.

## Proof

*Sufficiency.* At the points of each set choose basic
neighbourhoods inside its given open neighbourhood.
Their indices give thresholds on the two sides.
An edge shared by opposite stars would record an intersection
of two smaller basic neighbourhoods on opposite sides.

*Necessity.* Use the two unions of the corresponding basic
neighbourhoods. An intersection would record an edge with
both levels equal to the chosen thresholds. That edge would
belong to both stars. $\blacksquare$
