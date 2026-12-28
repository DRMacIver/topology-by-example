---
name: Cantor copies in large private extensions
kind: transfer
operator: large-private-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.LargePrivateExtension.cantor_iff
---
## Statement

The [large private extension](../operators/large-private-extension.md)
of $X$ [contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

Cantor space has no isolated points, so every copy in the extension
lies in $i(X)$. Conversely the embedding $i$ carries each Cantor
copy in $X$ to one in the extension. $\blacksquare$
