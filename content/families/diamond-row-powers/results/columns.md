---
name: 'Splitting uncountable sets of rows'
order: 6
status: lean
lean: TopologyByExample.DiamondRows.Construction.missing
---
## Statement

Let $A\subseteq X_C$ be uncountable. All but countably many columns
take both values on $A$.

## Proof

If uncountably many columns omit a fixed bit, apply the
[simultaneous pattern theorem](patterns.md) to the corresponding
one-term tuples. Choose a point of $A$ outside the countable exceptional
set and prescribe the omitted bit at that point. This is impossible.
Take the union of the two countable sets of exceptions.
$\blacksquare$
