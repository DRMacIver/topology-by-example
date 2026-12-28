---
name: Quasicomponents of private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: connected-quasicomponents
status: lean
lean: TopologyByExample.PrivateExtension.connectedQuasicomponents_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
has [connected quasicomponents](../properties/connected-quasicomponents.md)
if and only if $X$ does.

## Proof

The component of a point in the extension projects into the
component of its image in $X$. Conversely, expanding a component
of $X$ by adjoining the leaves above it gives a connected set.
Indeed, each leaf and the point below it form a connected pair,
since every neighbourhood of the latter contains the former.
Thus the components of the extension are exactly the expansions
of those of $X$.

Clopen sets separating distinct components of $X$ lift along the
projection to clopen separators in the extension. In the other
direction, restrict clopen separators to the original copy.
$\blacksquare$
