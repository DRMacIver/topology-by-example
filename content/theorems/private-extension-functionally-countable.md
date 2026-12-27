---
name: Functional countability in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: functionally-countable
status: lean
lean: TopologyByExample.PrivateExtension.functionallyCountable_iff
---
## Statement

The [private extension](../operators/private-extension.md)
of $X$ is [functionally countable](../properties/functionally-countable.md) if and only if $X$ is.

## Proof

Projection gives necessity by [continuous images](functionally-countable-continuous-images.md).
Conversely a continuous real function on the extension takes the same value
at each leaf as at its original point, since every neighbourhood of the
original point contains the leaf. Its range equals that of its restriction to $X$. $\blacksquare$
