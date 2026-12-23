---
name: Weight of a private extension
kind: transfer
operator: private-extension
clauses:
  - [~arg1.weight-at-most-c, ~arg1.cardinality-at-most-c, result.weight-at-most-c]
  - [~result.weight-at-most-c, arg1.weight-at-most-c]
status: lean
lean: TopologyByExample.PrivateExtension.weightAtMostContinuum_iff
lean_proof: >-
  ⟨fun hw hc ↦ TopologyByExample.PrivateExtension.weightAtMostContinuum_iff.mpr ⟨hw, hc⟩,
  fun h ↦ (TopologyByExample.PrivateExtension.weightAtMostContinuum_iff.mp h).1⟩
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ has
[weight at most the continuum](../properties/weight-at-most-c.md)
if and only if $X$ has both weight and
[cardinality](../properties/cardinality-at-most-c.md) at most the continuum.

## Proof

Expand each member of a base of $X$ by adjoining the two leaves
of every point in it. The resulting sets, together with the leaf
singletons, form a base of the extension. Its size is at most
$\mathfrak c+2\mathfrak c=\mathfrak c$ under the two bounds.

Conversely, a base of the extension restricts to a base of the copy
of $X$. It contains every isolated singleton and hence has size at
least $|X|$. $\blacksquare$
