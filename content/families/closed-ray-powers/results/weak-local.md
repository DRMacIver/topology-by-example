---
name: 'A single compact neighbourhood forces an endpoint'
order: 15
status: lean
lean: TopologyByExample.RayPowers.bot_of_compact_nhds
---
## Statement

If any point of $X$ has a compact neighbourhood, then $A$ has
a least element.

## Proof

The compact neighbourhood contains a [cylinder](cylinders.md)
$C(x,F)$. As $I$ is infinite, choose $i\notin F$. Projection onto
this coordinate sends the cylinder onto $A$, hence sends the
compact neighbourhood onto $A$. Apply the
[compactness criterion for a single closed-ray space](../../closed-ray-topologies/results/compact-iff.md). $\blacksquare$
