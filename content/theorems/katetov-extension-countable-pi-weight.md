---
name: Countable π-weight of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: countable-pi-weight
status: lean
lean: TopologyByExample.KatetovExtension.piWeight_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
has [countable π-weight](../properties/countable-pi-weight.md)
if and only if $X$ does.

## Proof

Every nonempty open set in the extension meets $X$ in a nonempty
open set by [density](katetov-extension-dense.md). Thus a π-base
of $X$ works in the whole extension, since $X$ is
[open](katetov-extension-embedding.md). Conversely, from a π-base
of the extension keep only the members contained in $X$. $\blacksquare$
