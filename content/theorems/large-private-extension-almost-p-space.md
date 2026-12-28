---
name: Large private extensions are almost P-spaces with dense isolated points
kind: transfer
operator: large-private-extension
clauses:
  - [result.almost-p-space]
  - [result.dense-isolated-points]
status: lean
lean: TopologyByExample.LargePrivateExtension.almostP
lean_proof: >-
  ⟨TopologyByExample.LargePrivateExtension.almostP,
  TopologyByExample.LargePrivateExtension.denseIsolated⟩
---
## Statement

Every [large private extension](../operators/large-private-extension.md)
is an [almost P-space](../properties/almost-p-space.md) with
[dense isolated points](../properties/dense-isolated-points.md).

## Proof

Every nonempty $G_\delta$ contains a leaf. Indeed, if it contains
$i(x)$, each open set in its defining intersection omits at most
$\mathfrak c$ leaves over $x$. Together they omit at most
$\mathfrak c$ such leaves, whereas even the leaves $d(x,0,A)$
number $2^{\mathfrak c}$.

Thus every nonempty $G_\delta$ has nonempty interior, and in particular
every nonempty open set meets the isolated points. $\blacksquare$
