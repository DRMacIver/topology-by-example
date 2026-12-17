---
name: Uniform metric bridge bouquet
arity: 1
lean: TopologyByExample.MetricBridge.UniformPlain {arg1}
notation: 'M_{u}({arg1})'
phrase: the uniform metric bridge bouquet over {arg1}
---
## Definition

Start from the [uniform metric bridge tree](../spaces/uniform-metric-bridge-tree/index.md). Choose a distinguished apex. For each $x\in X$ take a copy of the model,
identifying its distinguished apex with $x$, and identify all copies of each
remaining apex (keeping one point per remaining apex even if $X$ is empty).
Give the result the final topology for the inclusion of $X$ and the maps from
all the copies.
