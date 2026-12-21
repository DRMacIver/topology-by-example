---
value: true
status: lean
lean: TopologyByExample.ForestChain.countableDimensional
---
## Proof

In one forest choose a vertex $v$ and a set of its children whose
inverse image on the [interval at $v$](index.md) is clopen.
The union of the subtrees starting at these children is clopen. Its
inverse image on every other interval is either empty or the entire
interval.

At any fixed positive depth this gives a clopen base. In a neighbourhood
of a child indexed on its parent's interval, choose a clopen interval
neighbourhood of the corresponding index inside the inverse image,
avoiding the endpoint. Such neighbourhoods exist since initial segments
through a point are clopen and their differences form a base in an ordinal
interval. A child outside the enumeration can be chosen alone, giving
empty inverse image at its parent. At depth zero the roots are discrete
since the individual trees are clopen.

These same clopen sets separate points of the forest. A deeper vertex
can be separated from any shallower one, and at a common depth one
can distinguish different parents or different indices at the same
parent. Thus the forest is Hausdorff.

Take the levels of every copy, the [zero-dimensional copy of
$\beta\mathbb N$](contains-beta-nat.md) and the singletons of $T$.
These give a countable cover by zero-dimensional subspaces. $\blacksquare$
