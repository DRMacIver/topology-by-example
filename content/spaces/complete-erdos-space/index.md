---
name: Complete Erdős space
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.CompleteErdos
  module: TopologyByExample.Spaces.ErdosProfile
references:
- source: erdos-1940
  locator: pp. 734–736
---
## Definition

Let $H=\ell^2(\mathbb N,\mathbb R)$ with its norm metric, and put
$$A=\{0\}\cup\{1/(n+1):n\in\mathbb N\}.$$
**Complete Erdős space** is
$$E_c=\{x\in H:x_i\in A\text{ for every }i\in\mathbb N\},$$
with the subspace topology inherited from $H$. Its distinguished point $0$ is the zero sequence.

## Description

The space is [completely metrizable](completely-metrizable.md), [separable](separable.md) and [totally separated](totally-separated.md), but [not zero-dimensional](zero-dimensional.md). Its [small inductive dimension is one](results/dimension-one.md). It has [cardinality continuum](cardinality-c.md) and is [not σ-compact](sigma-compact.md).

It is the [closure of the strictly positive reciprocal-coordinate sequences](results/positive-closure.md), has [no isolated points](results/no-isolated-points.md), and is [homeomorphic to its square](results/square.md). Every [metric sphere is zero-dimensional](results/spheres.md), while every [compact subset has empty interior](results/compact-interior.md).
