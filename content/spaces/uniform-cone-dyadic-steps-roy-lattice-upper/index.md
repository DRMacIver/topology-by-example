---
name: "Uniform-height cone over the dyadic step functions with values in Roy's lattice without its lowest line"
construction:
  operator: uniform-cone
  args: [dyadic-steps-roy-lattice-upper]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.UniformCone (TopologyByExample.DyadicSteps TopologyByExample.RoyLattice.Upper)"
  module: TopologyByExample.Operators.DyadicStepFunctionsProperties
forms:
  subject: "the uniform-height cone over the space of dyadic step functions with values in Roy's lattice without its lowest line"
---
## Definition

Let $X$ be the [space of dyadic step functions with values in Roy's lattice without its lowest line](../dyadic-steps-roy-lattice-upper/index.md). The space is the [uniform-height cone](../../operators/uniform-cone.md) $C_u(X)$.

## Description

Let $L$ be [Roy's lattice without its lowest line](../roy-lattice-upper/index.md), so that $X$ is the space $S(L)$ of dyadic step functions with values in $L$. The lattice $L$ is [countable](../roy-lattice-upper/countable.md), [first countable](../roy-lattice-upper/first-countable.md), [connected](../roy-lattice-upper/has-dispersion-point.md), [Urysohn](../roy-lattice-upper/urysohn.md) and [semiregular](../roy-lattice-upper/semiregular.md). So $X$ is [countable](../../theorems/dyadic-step-functions-countable.md), [first countable](../../theorems/dyadic-step-functions-first-countable.md), [connected](../../theorems/dyadic-step-functions-connected.md), [locally connected](../../theorems/dyadic-step-functions-locally-connected.md), [Urysohn](../../theorems/dyadic-step-functions-urysohn.md) and [semiregular](../../theorems/dyadic-step-functions-semiregular.md). In particular it is [second countable](../../theorems/countable-first-countable-implies-second-countable.md). It is [a countable union of nowhere dense sets](../../theorems/dyadic-step-functions-not-second-category.md). The lattice $L$ is countable and connected and has more than one point, so it is not functionally Hausdorff, because [functionally Hausdorff spaces with fewer than $\mathfrak c$ points are totally separated](../../theorems/functionally-hausdorff-cardinality-less-than-c-implies-totally-separated.md). Therefore [neither is $X$](../../theorems/dyadic-step-functions-functionally-hausdorff.md).

The cone is [path connected](../../theorems/uniform-cone-path-connected.md) and [locally connected](../../theorems/uniform-cone-locally-connected.md). It is [second countable](../../theorems/uniform-cone-second-countable.md) and [σ-compact](../../theorems/uniform-cone-sigma-compact.md), since $X$ is countable. It is [Urysohn](../../theorems/uniform-cone-urysohn.md) and [semiregular](../../theorems/uniform-cone-semiregular.md), but [not functionally Hausdorff](../../theorems/uniform-cone-functionally-hausdorff.md). It is [a countable union of nowhere dense sets](../../theorems/uniform-cone-second-category.md).
