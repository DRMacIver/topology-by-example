---
name: Resolvability of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: resolvable
status: lean
lean: TopologyByExample.KatetovExtension.resolvable_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
is [resolvable](../properties/resolvable.md)
if and only if $X$ is.

## Proof

Two disjoint dense sets in $X$ remain dense by
[density](katetov-extension-dense.md) of $X$ in the extension.
Conversely, two disjoint dense sets in the extension have disjoint
dense traces on the [open copy](katetov-extension-embedding.md) of $X$. $\blacksquare$
