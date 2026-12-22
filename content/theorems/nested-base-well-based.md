---
name: Selecting well-ordered neighbourhood bases from chains
kind: general
concerns: {properties: [well-based]}
status: lean
lean: TopologyByExample.StrongLocalNested.wellBased_of_nested
---
## Statement

If a space has a base in which any two intersecting members are comparable
by inclusion, it is [well-based](../properties/well-based.md).

## Proof

Fix $x$. The basic neighbourhoods of $x$ form a chain under inclusion.
Give them an arbitrary well-order and retain a member if it contains no
earlier member. Two retained members must occur in decreasing order of
inclusion, since the later one cannot contain the earlier one.

Given any neighbourhood $V$ of $x$, consider the first basic
neighbourhood of $x$ contained in $V$. It was retained, since any
earlier member it contained would also lie in $V$. Thus the retained
members form a neighbourhood base well-ordered by reverse inclusion.
$\blacksquare$
