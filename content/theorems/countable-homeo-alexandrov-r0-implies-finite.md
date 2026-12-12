---
name: Alexandrov R₀ spaces with countable homeomorphism group are finite
kind: implication
hypotheses: [countable-homeomorphism-group, alexandrov, r0]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_countableHomeo_alexandrov_r0
---
## Statement

Every [Alexandrov](../properties/alexandrov.md) [R₀](../properties/r0.md)
space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

The points with the same open neighbourhoods as $x$ form its
[least open neighbourhood](alexandrov-r0-implies-zero-dimensional.md).
These classes partition the space into clopen indiscrete subspaces.
Any permutation within a class preserves all open sets and thus extends
by the identity to a homeomorphism of the space.

Each class is finite, since the permutation group of an infinite set
is uncountable by [independent swaps](discrete-countable-homeo-implies-finite.md).
There can be only finitely many classes of size at least two, since
independently swapping or fixing one pair in each of countably many
such classes would again give uncountably many homeomorphisms.
The union of all singleton classes is clopen and discrete, so all its
permutations also extend by the identity. It too is finite. $\blacksquare$
