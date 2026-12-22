---
name: The finite support extension of a space with at least two points fails complete normality
kind: transfer
operator: finite-support-extension
clauses:
  - [~result.completely-normal]
conditions: [arg1.nontrivial]
status: lean
lean: TopologyByExample.FiniteSupportExtension.not_completelyNormal
---
## Statement

If $X$ has at least two points, its
[finite support extension](../operators/finite-support-extension.md)
is not [completely normal](../properties/completely-normal.md).

## Proof

For distinct $a,b \in X$, neither of the vertices $v_{\{a\}}$ and $v_{\{b\}}$
lies in the closure of the other singleton. Indeed, all original points
together with $v_\varnothing$ and either one of these vertices form an open
set omitting the other. Yet every neighbourhood of either vertex contains
$v_\varnothing$, so the two singletons have no disjoint neighbourhoods.
$\blacksquare$
