---
name: Countable tightness and open extensions
kind: transfer
operator: open-extension
rule: iff-all
property: countable-tightness
status: lean
lean: TopologyByExample.OpenExtension.tightness_iff
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has [countable tightness](../properties/countable-tightness.md) if and only if $X$ has countable tightness.

## Proof

Countable tightness passes to every subspace, since the subspace closure of a set is the trace of its ambient closure.

For an old point $x$ in the closure of $A$, openness of $X$ gives $x\in\overline{A\cap X}$ in $X$. A countable witness in $A\cap X$ still works in the extension. For the added point, any singleton from the nonempty set $A$ suffices because the whole space is its only neighbourhood. $\blacksquare$
