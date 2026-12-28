---
name: Neighbourhood assignments on large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~result.van-douwen-d-space, arg1.van-douwen-d-space]
status: lean
lean: TopologyByExample.LargePrivateExtension.vanDouwenD
---
## Statement

If the [large private extension](../operators/large-private-extension.md)
of $X$ is a [D-space](../properties/van-douwen-d-space.md), then so
is $X$.

## Proof

Apply [closed heredity](closed-subspace-van-douwen-d-space.md)
to the original copy $i(X)$. $\blacksquare$
