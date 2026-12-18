---
name: Countable spread is invariant under closed extension
kind: transfer
operator: closed-extension
rule: iff-all
property: countable-spread
status: lean
lean: TopologyByExample.CountableSpread.closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ has
[countable spread](../properties/countable-spread.md) if and only if
$X$ does.

## Proof

The original space embeds as a subspace with one point missing.
Every discrete subspace of $X$ therefore remains discrete in the
extension. Conversely, deleting the new point from any discrete
subspace of the extension leaves a discrete subspace of $X$.
Adding back one point preserves countability. $\blacksquare$
