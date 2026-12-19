---
name: 'Pointwise function space on the continuum power of the real line'
aliases: ['$C_p(\mathbb R^{\mathfrak c})$', 'Second pointwise iterate of the discrete real line']
construction:
  operator: pointwise-function-space
  args: [reals-continuum-power, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace TopologyByExample.RealsContinuumPower ℝ
  module: TopologyByExample.Spaces.CpDiscreteReals
forms:
  subject: 'the pointwise function space on $\mathbb R^{\mathfrak c}$'
---
## Definition

Put $E=\mathbb R^{[0,1]}$, the [continuum power of the real line](../reals-continuum-power/index.md).
The points of $C_p(E)$ are the continuous functions $E\to\mathbb R$.
A basic neighbourhood restricts the function values on finitely many
members of $E$ to open intervals.

## Description

Let $D$ be the [discrete real line](../discrete-reals/index.md).
Since $E$ is [homeomorphic to $C_p(D)$](../reals-continuum-power/results/pointwise-functions.md),
[precomposition with this homeomorphism](../../theorems/pointwise-function-space-homeomorphic-domains.md) identifies $C_p(E)$ with $C_p(C_p(D))$.
Indeed, a restriction at a point of one domain becomes a restriction at
the corresponding point of the other.

The space $E$ is [separable](../reals-continuum-power/separable.md).
Its function space $C_p(E)$ therefore has a
[separable metrizable compression](../../theorems/pointwise-function-space-compression-separable-domain.md).
Yet $C_p(E)$ itself is nonseparable. By the
[double iteration theorem](../../theorems/cp-separable-domain.md),
its separability would force the uncountable discrete space $D$ to be separable.
