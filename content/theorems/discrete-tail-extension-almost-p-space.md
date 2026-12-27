---
name: 'The almost P property of a discrete tail extension'
kind: transfer
operator: discrete-tail-extension
clauses:
  - [~result.almost-p-space, arg1.empty-space-property]
  - [~arg1.empty-space-property, result.almost-p-space]
status: lean
lean: TopologyByExample.DiscreteTailExtension.almostP_iff
lean_proof: >-
  ⟨TopologyByExample.DiscreteTailExtension.almostP_iff.mp,
  TopologyByExample.DiscreteTailExtension.almostP_iff.mpr⟩
---
## Statement

The [discrete tail extension](../operators/discrete-tail-extension.md)
$D_\omega(X)$ is an [almost P-space](../properties/almost-p-space.md)
if and only if $X$ is [empty](../properties/empty-space-property.md).

## Proof

The set of roots is $\bigcap_n T_n$, so it is a $G_\delta$ set.
Its interior is empty because the
[leaves are dense](discrete-tail-extension-dense-isolated-points.md).
Thus the almost P property forces the set of roots to be empty.
Conversely, if $X$ is empty the extension is empty and satisfies
the property vacuously. $\blacksquare$
