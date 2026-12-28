---
name: A Cantor set meeting an open subspace
kind: general
concerns: {properties: [contains-cantor-set]}
status: lean
lean: TopologyByExample.ContainsCantorSet.of_open_trace
---
## Statement

An open subspace meeting a copy of the Cantor set
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

The intersection is a nonempty open subspace of the Cantor set.
It is Polish as an open subspace of a Polish space. It is uncountable,
since otherwise this Baire space would be a countable union of
nowhere dense singletons. The
[perfect set theorem](uncountable-polish-contains-cantor-set.md)
now gives a Cantor set inside the intersection. $\blacksquare$
