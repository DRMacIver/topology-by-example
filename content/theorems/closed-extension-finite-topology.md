---
name: "Finitely many open sets in the closed extension"
kind: transfer
operator: closed-extension
rule: iff-all
property: finitely-many-open-sets
status: lean
lean: TopologyByExample.BasisMultiplicity.closed_extension_finite
---
## Statement

The [closed extension](../operators/closed-extension.md) of $X$ has
[finitely many open sets](../properties/finitely-many-open-sets.md)
if and only if $X$ does.

## Proof

Traces on the original space give all open sets of $X$. For each
trace there are at most two choices, according as the open set contains
the added point or misses it. $\blacksquare$
