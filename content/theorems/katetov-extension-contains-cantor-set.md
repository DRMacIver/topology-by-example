---
name: Cantor sets in the Katětov extension
kind: transfer
operator: katetov-extension
rule: iff-all
property: contains-cantor-set
status: lean
lean: TopologyByExample.KatetovExtension.containsCantor_iff
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of $X$
[contains a Cantor set](../properties/contains-cantor-set.md)
if and only if $X$ does.

## Proof

A Cantor set in the extension cannot lie in the
[discrete remainder](katetov-extension-remainder.md). It meets the
[open copy](katetov-extension-embedding.md) of $X$, so
[its trace contains a Cantor set](cantor-open-trace.md).
The converse follows by inclusion. $\blacksquare$
