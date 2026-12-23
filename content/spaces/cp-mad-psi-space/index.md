---
name: 'Pointwise function space $C_p(\Psi)$'
aliases: [Pointwise function space on the MAD Ψ-space]
construction:
  operator: pointwise-function-space
  args: [mad-psi-space, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace TopologyByExample.MADPsiSpace ℝ
  module: TopologyByExample.Theorems.ParameterizedHL.CpMADPsi
forms:
  subject: 'the pointwise function space $C_p(\Psi)$'
---
## Definition

Let $\Psi$ be the [MAD Ψ-space](../mad-psi-space/index.md).
The space $C_p(\Psi)$ consists of the continuous functions
$f\colon\Psi\to\mathbb R$ with the
[topology of pointwise convergence](../../operators/pointwise-function-space.md).
Write $r(f)=(f(n))_{n\in\mathbb N}$ for the restriction of $f$ to the
isolated points.

## Description

A [closed discrete family](closed-discrete-continuum.md) of functions
becomes a [copy of Cantor space](results/discrete-cantor-codes.md)
after restriction to the isolated points. Despite the large discrete
subspace, $C_p(\Psi)$ satisfies the
[countable chain condition](../../theorems/pointwise-function-space-countable-chain-condition.md).
It is [not separable](separable.md).
