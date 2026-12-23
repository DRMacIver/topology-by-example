---
name: "Countable power of the dyadic step functions with values in Roy's lattice without its lowest line"
construction:
  operator: countable-power
  args: [dyadic-steps-roy-lattice-upper]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace
    lean_proof: "by have : Nontrivial (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper) := (by by_contra h; have := not_nontrivial_iff_subsingleton.1 h; exact TopologyByExample.DyadicSteps.not_sequentiallyDiscreteSpace (X := TopologyByExample.RoyLattice.Upper) inferInstance); infer_instance"
lean:
  type: "ℕ → TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper"
  module: TopologyByExample.Operators.DyadicStepFunctionsProperties
forms:
  subject: "the countable power of the space of dyadic step functions with values in Roy's lattice without its lowest line"
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). The space is the [countable power](../../operators/countable-power.md) $X^{\mathbb N}$.

## Description

Let $L$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md), so that $X$ is the space $S(L)$ of dyadic step functions with values in $L$. The lattice $L$ is [countable](../roy-lattice-upper/countable.md), [first countable](../roy-lattice-upper/first-countable.md), [connected](../roy-lattice-upper/has-dispersion-point.md), [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). So $X$ is [countable](../../theorems/dyadic-step-functions-countable.md), [first countable](../../theorems/dyadic-step-functions-first-countable.md), [connected](../../theorems/dyadic-step-functions-connected.md), [locally connected](../../theorems/dyadic-step-functions-locally-connected.md), [Urysohn](../../theorems/dyadic-step-functions-urysohn.md) and [semiregular](../../theorems/dyadic-step-functions-semiregular.md). In particular it is [second countable](../../theorems/countable-first-countable-implies-second-countable.md). It is [a countable union of nowhere dense sets](../../theorems/dyadic-step-functions-not-second-category.md). The lattice $L$ is countable and connected and has more than one point, so it is not functionally Hausdorff, because [functionally Hausdorff spaces with fewer than $\mathfrak c$ points are totally separated](../../theorems/functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md). Therefore [neither is $X$](../../theorems/dyadic-step-functions-functionally-hausdorff.md).

The power $X^{\mathbb N}$ is [second countable](../../theorems/countable-power-second-countable.md), [connected](../../theorems/countable-power-connected.md), [locally connected](../../theorems/countable-power-locally-connected.md), [Urysohn](../../theorems/countable-power-urysohn.md) and [semiregular](../../theorems/countable-power-semiregular.md), but [not functionally Hausdorff](../../theorems/countable-power-functionally-hausdorff.md). It is [a countable union of nowhere dense sets](../../theorems/countable-power-second-category.md).

The space $X$ is not compact, since [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md) and hence [completely regular](../../theorems/normal-r0-implies-completely-regular.md) and [functionally Hausdorff](../../theorems/completely-regular-t0-implies-functionally-hausdorff.md). So $X^{\mathbb N}$ is [not σ-compact](../../theorems/countable-power-sigma-compact.md), although $X$ is countable.
