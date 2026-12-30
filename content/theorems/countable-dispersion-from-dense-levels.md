---
name: Countable dispersion sets from a dense set of countable levels
kind: general
concerns: {properties: [has-countable-dispersion-set, totally-disconnected]}
status: lean
lean: TopologyByExample.DispersionLevels.from_levels
---
## Statement

Let $h:X\to\mathbb R$ be continuous. Suppose that $h^{-1}(r)$ is
countable for a dense set of real numbers $r$, and
[totally disconnected](../properties/totally-disconnected.md)
except possibly at countably many levels. If each exceptional level
has a [countable dispersion set](../properties/has-countable-dispersion-set.md),
then so does $X$. No separation axiom is required.

## Proof

Choose a countable dense set $D$ of values with countable fibres.
Delete $h^{-1}(D)$ together with a countable dispersion set from
each exceptional fibre. This deletes only countably many points.

The image of a connected subset of the remainder is a connected
subset of $\mathbb R$ missing $D$. If it contained two different
values it would contain the entire interval between them. It thus
lies in one level, where the remaining set is totally disconnected.
This proves the claim. $\blacksquare$
