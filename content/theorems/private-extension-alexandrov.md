---
name: The Alexandrov property in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: alexandrov
status: lean
lean: TopologyByExample.PrivateExtension.alexandrovDiscrete_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [Alexandrov](../properties/alexandrov.md) if and only if $X$ is.

## Proof

If $X$ is Alexandrov, any intersection of open sets of the extension
has open trace on $X$. Whenever the intersection contains an original
point, it contains both its leaves as well. Thus the intersection is
open. Conversely, the Alexandrov property passes to the original
subspace. $\blacksquare$
