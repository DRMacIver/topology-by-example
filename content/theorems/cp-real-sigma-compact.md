---
name: σ-compactness of the real pointwise function space
kind: general
concerns:
  properties: [completely-regular, t1, sigma-compact, finite]
  operators: [pointwise-function-space]
  spaces: [real-line]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.sigmaCompact_real_iff
---
## Statement

For a [completely regular](../properties/completely-regular.md)
[$T_1$](../properties/t1.md) space $X$, the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,\mathbb R)$ is [σ-compact](../properties/sigma-compact.md)
if and only if $X$ is [finite](../properties/finite.md).

## Proof

The [real line](../spaces/real-line/index.md) is Hausdorff and contains a
nonconstant path, so σ-compactness of $C_p(X,\mathbb R)$
[forces $X$ to be discrete](pointwise-function-space-sigma-compact-domain-discrete.md).
Since the real line is [noncompact](../spaces/real-line/compact.md),
the [discrete domain theorem](pointwise-function-space-sigma-compact-discrete.md)
then forces $X$ to be finite.

Conversely, the intervals $[-n,n]$ form a countable compact cover of
$\mathbb R$, so the [finite domain theorem](pointwise-function-space-sigma-compact-finite.md)
applies. $\blacksquare$
