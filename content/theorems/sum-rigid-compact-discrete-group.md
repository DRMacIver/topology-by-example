---
name: A compact rigid summand makes the homeomorphism group of a sum of two rigid spaces discrete
kind: general
concerns: {properties: [compact, rigid, compact-open-homeo-group], operators: [sum]}
status: lean
lean: TopologyByExample.IndependentProjection.discreteTopology_sum_of_rigid
---
## Statement

Suppose $X$ and $Y$ are [rigid](../properties/rigid.md) and $X$ is
[compact](../properties/compact.md). The compact-open topology on the
homeomorphism group of the [sum](../operators/sum.md) $X\sqcup Y$ is
discrete.

## Proof

The condition $h(X)\subseteq X$ defines an open neighbourhood of the identity
because $X$ is both compact and open in the sum. But
[every such $h$ satisfies $h^2=\mathrm{id}$](sum-rigid-involutions.md),
so applying $h$ to this inclusion gives the reverse inclusion. Hence
$h$ preserves both summands and by rigidity must be the identity. The
identity is therefore isolated. The same holds at any other group element,
since translation by a fixed homeomorphism preserves the compact-open
topology. $\blacksquare$
