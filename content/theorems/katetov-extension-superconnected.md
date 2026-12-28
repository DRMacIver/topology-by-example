---
name: Superconnectedness passes to the Katětov extension
kind: transfer
operator: katetov-extension
rule: all-implies
property: superconnected
status: lean
lean: TopologyByExample.KatetovExtension.superconnected
---
## Statement

The [Katětov extension](../operators/katetov-extension.md) of a
[superconnected](../properties/superconnected.md) space is superconnected.

## Proof

Let $U_1,\ldots,U_n$ be nonempty open sets in the extension.
Their traces on $X$ are nonempty by [density](katetov-extension-dense.md).
A common point of the closures of the traces in $X$ belongs to
every $\overline{U_i}$ in the extension. $\blacksquare$
