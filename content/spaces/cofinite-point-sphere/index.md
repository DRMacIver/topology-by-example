---
name: Cofinite-point extension of the sphere
construction:
  operator: cofinite-point
  args: [sphere]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.Sphere.nonempty
    lean_proof: "by have := TopologyByExample.Sphere.nonempty; infer_instance"
lean:
  type: "TopologyByExample.CofinitePoint (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)"
  module: TopologyByExample.Spaces.CofinitePointSphere
forms:
  subject: the cofinite-point extension of the sphere
---
## Definition

Adjoin a point $p$ to the ordinary [sphere](../sphere/index.md) $S^2$.
The open sets of the [cofinite-point extension](../../operators/cofinite-point.md)
$E(S^2)$ are the open subsets of $S^2$ and the complements in $E(S^2)$
of finite subsets of $S^2$.

## Description

The sphere is [compact](../sphere/compact.md) and
[metrizable](../sphere/metrizable.md), hence
[Hausdorff](../../theorems/metrizable-implies-t2.md).
Since the sphere itself is compact, testing closedness on its compact
subspaces suffices. Thus $E(S^2)$ is a
[$k_3$-space](../../theorems/cofinite-point-k3-space.md) of
[dimension at most one](../../theorems/cofinite-point-dim-at-most-one.md).
The open copy of $S^2$ retains its [higher homotopy](aspherical.md), so this
dimension bound and the compact Hausdorff subspace test together do
not imply asphericity.
