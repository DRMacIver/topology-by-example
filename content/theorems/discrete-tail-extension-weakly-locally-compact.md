---
name: 'Compact neighbourhoods in a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.weakly-locally-compact, arg1.locally-finite]
status: lean
lean: TopologyByExample.DiscreteTailExtension.locallyFinite_of_weaklyLocallyCompact
---
## Statement

If the [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is [weakly locally compact](../properties/weakly-locally-compact.md),
then $X$ is [locally finite](../properties/locally-finite.md).

## Proof

Inside a compact neighbourhood $K$ of a root $x$ take a basic
neighbourhood $p^{-1}(U)\cap T_n$ of $x$. The intersection of row $n$
with $K$ is closed in $K$ and discrete, so it is finite. It contains
$d(y,n)$ for every $y\in U$. Hence $U$ is a finite neighbourhood of
$x$ in $X$. $\blacksquare$
