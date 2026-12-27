---
name: 'The Boolean ring of ranked supports'
order: 2
status: lean
lean: TopologyByExample.RankedSupports.ideal_properties
---
## Statement

Under symmetric difference and intersection, $X_1$ is a
[Lindelöf](../values/lindelof.md) topological Boolean ring
without identity. Its underlying space is
[not a D-space](../values/van-douwen-d-space.md).

## Proof

Every subset of an admitted support occurs at the same rank.
To represent a union of two supports, attach its elements as
children of a new root whose rank is the maximum of the two
old ranks. Keep both finite lists of sparse sets with their
original bounds. This admits the new label.

Thus the supports form an ideal in the power set of the admitted
labels. Symmetric difference, intersection and negation are
continuous coordinatewise, and each element is idempotent under
multiplication. Every singleton of an admitted label occurs as
a support, so a multiplicative identity would have to contain
every such label. There are [uncountably many](sizes.md), while
each support is countable. The Lindelöf assertion follows from
the product theorem with one factor. For the D-property use
the neighbourhood assignment in the linked proof. $\blacksquare$
