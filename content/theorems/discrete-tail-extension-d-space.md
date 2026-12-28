---
name: Directed suprema among the roots of a discrete tail extension
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.d-space, arg1.d-space]
status: lean
lean: TopologyByExample.DiscreteTailExtension.dSpace_base
---
## Statement

If the [discrete tail extension](../operators/discrete-tail-extension.md)
of $X$ is a [$d$-space](../properties/d-space.md), then so is $X$.

## Proof

The roots are a closed copy of $X$. They inherit $T_0$ and the
specialisation order restricts to their own specialisation order.
Each nonempty directed subset of the roots has a supremum in the
extension lying in its closure. The closure consists of roots, so
this supremum is also a supremum in $X$ and lies in the closure
there. $\blacksquare$
