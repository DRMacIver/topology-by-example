---
name: Private sequence extensions of KC spaces
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.kc-space, result.kc-space]
status: lean
lean: TopologyByExample.FiniteLeafExtension.kc
lean_proof: 'fun h ↦ @TopologyByExample.FiniteLeafExtension.kc X _ h'
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
of a [KC space](../properties/kc-space.md) is KC.

## Proof

Let $K$ be compact in the extension. Every leaf outside $K$ has an
open singleton disjoint from $K$. Consider an original point
$x\notin K$. Its fibre under projection is closed because singletons
in $X$ are compact and hence closed. The intersection of this fibre
with $K$ is a compact set of isolated points, hence finite.

Delete these finitely many leaves from $K$. The rest is compact and
its projection is a compact subset of $X$ missing $x$. That projection
is closed, so its complement is a neighbourhood of $x$. Expanding
this neighbourhood and omitting the deleted leaves gives an open
neighbourhood disjoint from $K$. Thus $K$ is closed. $\blacksquare$
