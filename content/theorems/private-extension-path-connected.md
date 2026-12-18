---
name: Path connectedness in a private extension
kind: transfer
operator: private-extension
rule: iff-all
property: path-connected
status: lean
lean: TopologyByExample.PrivateExtension.pathConnected_iff
---
## Statement

The [private extension](../operators/private-extension.md) is path connected
if and only if $X$ is path connected.

## Proof

Expansion preserves path connected sets. Indeed each $x$ is joined
to either leaf by a path taking value $x$ at zero and the leaf at every
positive time. This is continuous since every neighbourhood of $x$
contains the leaf. Thus paths in $X$ suffice to join all points in the
extension if $X$ is path connected. Conversely, project paths to $X$. $\blacksquare$
