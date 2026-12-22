---
name: "Dyadic step functions with values in Roy's lattice without its lowest line"
construction:
  operator: dyadic-step-functions
  args: [roy-lattice-upper]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Upper))"}
lean:
  type: TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper
  module: TopologyByExample.Operators.DyadicStepFunctionsProperties
forms:
  subject: "the space of dyadic step functions with values in Roy's lattice without its lowest line"
---
## Definition

Let $X$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md). The space is the [space of dyadic step functions](../../operators/dyadic-step-functions.md) $S(X)$: the functions $[0,1)\to X$ that are constant on the dyadic intervals of some level, with the topology of convergence in measure.

## Description

The space $X$ is [countable](../roy-lattice-upper/countable.md), [connected](../roy-lattice-upper/has-dispersion-point.md), [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). So $S(X)$ is [countable](../../theorems/dyadic-step-functions-countable.md), [connected](../../theorems/dyadic-step-functions-connected.md) and [locally connected](../../theorems/dyadic-step-functions-locally-connected.md). It is [Urysohn](../../theorems/dyadic-step-functions-urysohn.md) and [semiregular](../../theorems/dyadic-step-functions-semiregular.md).
