---
name: Boolean functions on the discrete real line
status: lean
lean: TopologyByExample.CantorCubeContinuum.pointwise_functions
order: 1
---
## Statement

For the [discrete real line](../../discrete-reals/index.md) $D$ and the
[two-point discrete space](../../finite-discrete/index.md) $2$, the
[pointwise function space](../../../operators/pointwise-function-space.md)
$C_p(D,2)$ is homeomorphic to the Cantor cube $2^{\mathbb R}$. It is
compact and fails to have
[countable tightness](../../../properties/countable-tightness.md), so it
is not [Fréchet–Urysohn](../../../properties/frechet-urysohn.md).

## Proof

Every function on $D$ is continuous. Sending $f$ to $(f(x))_{x\in\mathbb R}$
therefore gives a bijection. The basic open sets on both sides prescribe
values at finitely many coordinates, so this is a homeomorphism.

The function space is [compact](../../../theorems/pointwise-function-space-compact-discrete.md).
It is therefore a [$k$-space](../../../properties/k1-space.md), since the
compact subspace test for closedness includes the whole space.
Since $D$ is uncountable, the [discrete-domain obstruction](../../../theorems/pointwise-function-space-discrete-tightness.md)
rules out countable tightness. Every Fréchet–Urysohn space is
[sequential](../../../theorems/frechet-urysohn-implies-sequential.md)
and hence has [countable tightness](../../../theorems/sequential-implies-countable-tightness.md).
$\blacksquare$
