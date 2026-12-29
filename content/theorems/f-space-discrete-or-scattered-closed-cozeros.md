---
name: Closed cozero sets from σ-discreteness or scatteredness
kind: general
concerns:
  properties: [f-space, k1-space, core-compact, locally-sigma-compact, sigma-discrete, scattered]
status: lean
lean: TopologyByExample.FSpace.closed_of_sigmaDiscrete_or_scattered
---
## Statement

Suppose an [F-space](../properties/f-space.md) is
[σ-discrete](../properties/sigma-discrete.md) or
[scattered](../properties/scattered.md). If it is a
[$k_1$-space](../properties/k1-space.md), or if it is both
[core-compact](../properties/core-compact.md) and
[locally σ-compact](../properties/locally-sigma-compact.md),
then all its cozero sets are closed.

## Proof

A nonclosed cozero set would give a
[σ-compact subspace mapping continuously onto $\beta\mathbb N$](f-space-sigma-compact-cozero-surjection.md).
This subspace inherits whichever of σ-discreteness and scatteredness
holds in the whole space. It is functionally countable in both the
[σ-discrete](sigma-compact-sigma-discrete-implies-functionally-countable.md)
and [scattered](sigma-compact-scattered-implies-functionally-countable.md)
cases. Composing with the surjection would make every continuous real
function on $\beta\mathbb N$ have countable range.

But $\beta\mathbb N$ is [compact](../spaces/stone-cech-naturals/compact.md)
and [Hausdorff](../spaces/stone-cech-naturals/t2.md).
Functional countability would make it
[scattered](compact-t2-functionally-countable-implies-scattered.md),
a [contradiction](../spaces/stone-cech-naturals/scattered.md).
$\blacksquare$

For a scattered space local σ-compactness is automatic here. Scattered spaces are
[$T_0$](scattered-implies-t0.md) and hence [sober](scattered-t0-implies-sober.md), and a
sober core-compact space is [locally compact](sober-core-compact-implies-locally-compact.md).
