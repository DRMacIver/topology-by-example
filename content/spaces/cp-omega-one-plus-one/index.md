---
name: 'Pointwise function space $C_p([0, \omega_1])$'
aliases: ['$C_p(\omega_1 + 1)$']
construction:
  operator: pointwise-function-space
  args: [omega-one-plus-one, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace (OnePoint TopologyByExample.OmegaOne) ℝ
  module: TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
forms:
  subject: 'the pointwise function space $C_p([0, \omega_1])$'
---
## Definition

$C_p([0, \omega_1])$ is the set of continuous real-valued functions on the
[closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md), with the topology of
pointwise convergence: the subspace topology from the product $\mathbb{R}^{[0, \omega_1]}$.

## Description

Every subspace of $C_p([0, \omega_1])$ is $\sigma$-metacompact, and the space itself is
metacompact. The indicator functions of the initial segments $[0, \alpha]$, $\alpha < \omega_1$,
form an uncountable closed discrete set, so the space is not Lindelöf; the same functions show
that it is not realcompact.

Every nonempty subset of this compact ordinal interval has a least point,
isolated in that subset. The interval is therefore scattered, so the function
space is [Fréchet–Urysohn](../../theorems/pointwise-function-space-compact-scattered.md).
The domain is uncountable, so this function space
[fails to be first countable](../../theorems/pointwise-function-space-first-countable-domain.md).
[Restriction to the countable ordinals](../cp-omega-one/results/restriction.md)
is a continuous linear bijection with discontinuous inverse.

Pointwise addition also makes this a
[topological group](../../theorems/pointwise-function-space-group.md)
which is [metacompact](metacompact.md) and fails to be paracompact.
Indeed, finite interpolation gives the
[countable chain condition](../../theorems/pointwise-function-space-countable-chain-condition.md).
Paracompactness would then
[imply Lindelöfness](../../theorems/paracompact-countable-chain-condition-implies-lindelof.md),
contradicting the [closed discrete set of indicators](lindelof.md).
