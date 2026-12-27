---
name: 'Second countability in both parameters'
order: 6
status: lean
lean: TopologyByExample.RayPowers.second_iff
---
## Statement

The power $X$ is [second countable](../../../properties/second-countable.md)
if and only if both $I$ and $A$ are countable.

## Proof

*Two countable sets.* There are only countably many choices of
a finite set of indices and a threshold in $A$ at each one. Use the
corresponding [cylinders](cylinders.md).

*Second countability forces both bounds.* The
[first countability criterion](first.md) gives countability of $I$.
Projection onto one coordinate carries a countable base to a countable
base since it is an open continuous surjection. Every base for the
[closed-ray topology](../../closed-ray-topologies/index.md) on $A$
contains each $[a,\to)$, the smallest neighbourhood of $a$.
These rays are all distinct. $\blacksquare$
