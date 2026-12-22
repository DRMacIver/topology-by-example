---
name: "Dyadic step functions with values in the Golomb space"
construction:
  operator: dyadic-step-functions
  args: [golomb-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.DyadicSteps TopologyByExample.GolombSpace
  module: TopologyByExample.Operators.DyadicStepFunctionsProperties
forms:
  subject: "the space of dyadic step functions with values in the Golomb space"
---
## Definition

Let $X$ be [the Golomb space](../golomb-space/index.md). The space is the [space of dyadic step functions](../../operators/dyadic-step-functions.md) $S(X)$: the functions $[0,1)\to X$ that are constant on the dyadic intervals of some level, with the topology of convergence in measure.

## Description

The space $X$ is [countable](../golomb-space/countable.md), [connected](../golomb-space/connected.md) and [Hausdorff](../golomb-space/t2.md), but [not Urysohn](../golomb-space/urysohn.md). So $S(X)$ is [countable](../../theorems/dyadic-step-functions-countable.md), [connected](../../theorems/dyadic-step-functions-connected.md) and [locally connected](../../theorems/dyadic-step-functions-locally-connected.md). It is [Hausdorff](../../theorems/dyadic-step-functions-t2.md) and [not Urysohn](../../theorems/dyadic-step-functions-urysohn.md).
