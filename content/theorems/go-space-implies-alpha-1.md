---
name: 'GO-spaces have property $\alpha_1$'
kind: implication
hypotheses: [go-space]
conclusion: alpha-1
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.alphaOne
cross_ids:
  pi-base: [T000809]
---
## Statement

Every GO-space has property $\alpha_1$.

## Proof

Suppose countably infinite sets $S_n$ converge to $x$. The countable
subspace consisting of their union together with $x$ inherits the
GO-space property by restricting the order. It has countable
tightness and hence [is first countable](go-space-countable-tightness-implies-first-countable.md).
Apply the [first countable diagonal argument](first-countable-implies-alpha-1.md)
in this subspace. The resulting set still converges to $x$ in the
original space.
$\blacksquare$
