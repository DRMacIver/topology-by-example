---
name: 'Iterated pointwise function space $C_p(C_p([0,\omega_1]))$'
aliases: ['$C_p^2([0,\omega_1])$']
construction:
  operator: pointwise-function-space
  args: [cp-omega-one-plus-one, real-line]
lean:
  type: TopologyByExample.PointwiseFunctionSpace (TopologyByExample.PointwiseFunctionSpace (OnePoint TopologyByExample.OmegaOne) ℝ) ℝ
  module: TopologyByExample.Theorems.CpTightness
forms:
  subject: 'the iterated pointwise function space $C_p(C_p([0,\omega_1]))$'
---
## Definition

Put $E = C_p([0,\omega_1])$, the [space of continuous real functions on the
closed ordinal interval](../cp-omega-one-plus-one/index.md) with pointwise
convergence. The points of $C_p(E)$ are continuous maps $F \colon E \to \mathbb{R}$.
A basic neighbourhood of $F$ restricts the values $F(f)$ at finitely many
functions $f \in E$ to open intervals containing those values.

## Description

The [Arhangel’skii–Pytkeev theorem](../../theorems/cp-countable-tightness-finite-powers.md)
gives countable tightness of $E$, since all finite powers of $[0,\omega_1]$
are compact. In fact $E$ is [Fréchet–Urysohn](../../theorems/pointwise-function-space-compact-scattered.md)
because the closed ordinal interval is scattered.
As $E$ is [completely regular](../../theorems/pointwise-function-space-completely-regular.md),
the Arhangel’skii–Pytkeev theorem gives uncountable tightness of $C_p(E)$,
since $E$ itself [is not Lindelöf](../cp-omega-one-plus-one/lindelof.md).
