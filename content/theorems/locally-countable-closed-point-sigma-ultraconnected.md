---
name: 'Closed specialisations in locally countable σ-connected spaces'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, locally-countable, sigma-connected]
conclusion: ultraconnected
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.ultra_of_sigma_local
---
## Statement

Suppose $X$ is [locally countable](../properties/locally-countable.md)
and [σ-connected](../properties/sigma-connected.md), with
[compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Then $X$ is [ultraconnected](../properties/ultraconnected.md).

## Proof

As in the [countable case](countable-closed-point-separation-countable-sigma-ultraconnected.md),
send each point to its unique closed specialisation in the quotient.
The fibres are closed. Each fibre lies in a countable open set,
since every neighbourhood of a representative of its value contains
the whole fibre.

Fix two points. Start with the union of countable open sets containing
their two fibres. At each step, for every point in the current set take
a countable open set containing its fibre, and replace the current set
by the union of these open sets. The sets increase. Their union over
all finite stages is countable, open and a union of whole fibres.

Partition $X$ into these fibres and the closed complement of their union,
omitting any empty part. This is a countable closed partition.
By σ-connectedness the two chosen points lie in the same fibre. A
representative of their common value belongs to both point closures. $\blacksquare$
