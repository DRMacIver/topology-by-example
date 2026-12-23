---
name: "Dyadic step functions with values in Roy's lattice space"
construction:
  operator: dyadic-step-functions
  args: [roy-lattice-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace
    lean_proof: "by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space) := (by by_contra h; have := not_nontrivial_iff_subsingleton.1 h; exact TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Space) inferInstance); infer_instance"
lean:
  type: TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Space
  module: TopologyByExample.Operators.DyadicStepFunctionsProperties
forms:
  subject: "the space of dyadic step functions with values in Roy's lattice space"
---
## Definition

Let $X$ be [Roy's lattice space](../roy-lattice-space/index.md). The space is the [space of dyadic step functions](../../operators/dyadic-step-functions.md) $S(X)$: the functions $[0,1)\to X$ that are constant on the dyadic intervals of some level, with the topology of convergence in measure.

## Description

The space $X$ is [countable](../roy-lattice-space/countable.md), [connected](../roy-lattice-space/has-dispersion-point.md) and [Urysohn](../roy-lattice-space/urysohn.md), but [not semiregular](../roy-lattice-space/semiregular.md). So $S(X)$ is [countable](../../theorems/dyadic-step-functions-countable.md), [connected](../../theorems/dyadic-step-functions-connected.md) and [locally connected](../../theorems/dyadic-step-functions-locally-connected.md). It is [Urysohn](../../theorems/dyadic-step-functions-urysohn.md) and [not semiregular](../../theorems/dyadic-step-functions-semiregular.md).
