---
name: Commutativity on a totally separated space is equivalent to orbits of size at most two
kind: general
concerns: {properties: [totally-separated, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.IndependentProjection.abelian_iff_pairs
---
## Statement

A [totally separated](../properties/totally-separated.md) space has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
if and only if each of its homeomorphism orbits has at most two points.

## Proof

If homeomorphisms commute, any two distinct points of an orbit are
separated by a clopen set and hence
[exhaust the orbit](abelian-clopen-orbit-pair.md). Conversely, if every
orbit has at most two points then the restrictions to each orbit are
permutations of a set of size at most two and therefore commute.
$\blacksquare$
