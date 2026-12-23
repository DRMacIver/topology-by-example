---
name: Boolean functions on the Cantor set
aliases: ['The clopen subsets of Cantor space with pointwise convergence', '$C_p(2^\omega,2)$']
construction:
  operator: pointwise-function-space
  args: [cantor-set, finite-discrete]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.nontrivial_cpBoolCantor, lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.nontrivial_cpBoolCantor"}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.nontrivial_cpBoolCantor}
lean:
  type: TopologyByExample.PointwiseFunctionSpace (ℕ → Bool) Bool
  module: TopologyByExample.Spaces.CpBoolExamples
forms:
  subject: 'the Boolean function space $C_p(2^\omega,2)$'
---
## Definition

Write $2=\{0,1\}$ for the [two-point discrete space](../finite-discrete/index.md)
and $C=2^{\mathbb N}$ for the [Cantor set](../cantor-set/index.md).
The [pointwise function space](../../operators/pointwise-function-space.md)
$C_p(C,2)$ consists of continuous maps $C\to 2$. Equivalently, its
points are clopen subsets of $C$, identified with their characteristic
functions. A basic neighbourhood of a clopen set $A$ prescribes
membership in $A$ at finitely many points of $C$.

## Description

This space is [countable](countable.md). Every function is the
[limit of an injective sequence](has-nontrivial-convergent-sequence.md)
of other functions, so there are [no isolated points](has-isolated-point.md).
Even so, the space is [not sequential](sequential.md). The
[compact subspace test](k1-space.md) also fails to detect all closed sets.

Boolean
functions on the [discrete real line](../discrete-reals/index.md) give
a [compact cube of uncountable tightness](../cantor-cube-continuum/results/boolean-pointwise-functions.md).
