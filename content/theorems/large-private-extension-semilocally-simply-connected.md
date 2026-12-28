---
name: Small loops in large private extensions
kind: transfer
operator: large-private-extension
clauses:
  - [~result.semilocally-simply-connected, arg1.semilocally-simply-connected]
status: lean
lean: TopologyByExample.LargePrivateExtension.semiSimple
---
## Statement

If the [large private extension](../operators/large-private-extension.md)
of $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md),
then so is $X$.

## Proof

Fix $x\in X$ and choose a neighbourhood of $i(x)$ whose loops
based there contract in the extension. A loop based at $x$ in the
inverse image of this neighbourhood under $i$ thus contracts after
composition with $i$. Composing the contraction with $\pi$ gives a
contraction in $X$ fixing $x$. $\blacksquare$
