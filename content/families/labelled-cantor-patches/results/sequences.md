---
name: 'Limit points of uncountable sets'
order: 11
when: [rich]
status: lean
lean: TopologyByExample.FibrePatches.System.Rich.sequence
---
## Statement

Every uncountable subset of $X$ contains a sequence converging in
$X$ to a point different from every term.

## Proof

Some label $y$ occurs on an uncountable subset $A$. Its
projection is uncountable. Apply [selection near $y$](selection.md)
with $A_n=A$ for all $n$. $\blacksquare$
