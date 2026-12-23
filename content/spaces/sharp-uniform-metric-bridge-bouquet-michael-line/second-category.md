---
value: false
status: lean
lean: TopologyByExample.MetricBridge.plain_isMeagre
lean_proof: "not_not_intro (TopologyByExample.MetricBridge.plain_isMeagre (A := TopologyByExample.SequentialBridge.I) _)"
---
The projection $\pi$ of $X$ onto the [uniform metric bridge tree](../uniform-metric-bridge-tree/index.md) $Y$ is continuous and open, so the inverse image of a nowhere dense set is nowhere dense. The tree is [a countable union of nowhere dense sets](../uniform-metric-bridge-tree/second-category.md), and so is $X=\pi^{-1}(Y)$. $\blacksquare$
