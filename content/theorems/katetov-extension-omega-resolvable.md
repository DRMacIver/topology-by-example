---
name: ω-resolvability of the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: omega-resolvable
status: lean
lean: TopologyByExample.KatetovExtension.omegaResolvable_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$ is
[ω-resolvable](../properties/omega-resolvable.md) if and only if $X$ is.

## Proof

A sequence of pairwise disjoint dense sets in $X$ remains such a
sequence in the extension since $X$ is [dense](katetov-extension-dense.md)
there. Conversely, every nonempty open set in $X$ is
[open in the extension](katetov-extension-embedding.md), so the traces on
$X$ of pairwise disjoint dense sets are again pairwise disjoint and
dense. $\blacksquare$
