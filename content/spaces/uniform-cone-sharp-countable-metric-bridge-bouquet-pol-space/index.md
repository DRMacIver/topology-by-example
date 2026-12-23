---
name: "Uniform-height cone over the sharp countable metric bridge bouquet over Pol's space"
construction:
  operator: uniform-cone
  args: [sharp-countable-metric-bridge-bouquet-pol-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone TopologyByExample.LiphamPol.CountablePol"
  module: TopologyByExample.Spaces.LiphamPolWitnesses
forms:
  subject: "the uniform-height cone over the sharp countable metric bridge bouquet over Pol's space"
---
## Definition

Let $X$ be the [sharp countable metric bridge bouquet over Pol's space](../sharp-countable-metric-bridge-bouquet-pol-space/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$ over $X$. It is obtained from the product $X\times(0,1]$ by adding an apex, whose basic neighbourhoods consist of the apex and all points $(x,t)$ with $t<\varepsilon$, for $\varepsilon>0$.

## Description

The cone is [perfectly normal](../../theorems/uniform-cone-perfectly-normal.md) and [first countable](../../theorems/uniform-cone-first-countable.md), but [not metacompact](../../theorems/uniform-cone-metacompact.md) and [not Lindelöf](../../theorems/uniform-cone-lindelof.md). It is [path connected](../../theorems/uniform-cone-path-connected.md), like every cone, but [not locally connected](../../theorems/uniform-cone-locally-connected-reflection.md).

Each of these properties apart from path connectedness reflects the same property of $X$. The bouquet $X$ is [perfectly normal](../sharp-countable-metric-bridge-bouquet-pol-space/perfectly-normal.md) and [first countable](../sharp-countable-metric-bridge-bouquet-pol-space/first-countable.md), but [not metacompact](../sharp-countable-metric-bridge-bouquet-pol-space/metacompact.md), [not Lindelöf](../sharp-countable-metric-bridge-bouquet-pol-space/lindelof.md) and [not locally connected](../sharp-countable-metric-bridge-bouquet-pol-space/locally-connected.md). It is [biconnected](../sharp-countable-metric-bridge-bouquet-pol-space/biconnected.md): it is connected, but cannot be partitioned into two connected subsets with at least two points each. The cone contains $X$ as the closed subspace of points $(x,1)$.

Finally, $X$ is [meagre](../sharp-countable-metric-bridge-bouquet-pol-space/second-category.md) and [does not satisfy the countable chain condition](../sharp-countable-metric-bridge-bouquet-pol-space/countable-chain-condition.md), and so the cone is [meagre](../../theorems/uniform-cone-second-category.md) and [does not satisfy the countable chain condition](../../theorems/uniform-cone-countable-chain-condition.md).
