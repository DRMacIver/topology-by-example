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
