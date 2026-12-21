---
name: Directed suprema in a private extension
kind: transfer
operator: private-extension
clauses:
  - [~result.d-space, arg1.d-space]
status: lean
lean: TopologyByExample.PrivateExtension.dSpace_base
---
## Statement

If the [private extension](../operators/private-extension.md) of $X$
is a [$d$-space](../properties/d-space.md), then so is $X$.

## Proof

The original space $X$ is a closed subspace, so it inherits $T_0$
and its specialisation order is the restriction of that of the
extension. Each nonempty directed subset of $X$ has a supremum in
the extension lying in its closure. That closure is contained in $X$,
so this is also the supremum in $X$ and lies in the closure there.
$\blacksquare$
