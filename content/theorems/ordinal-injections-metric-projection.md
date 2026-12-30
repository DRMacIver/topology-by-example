---
name: A metric projection obstructs contraction of an ordinal injection
kind: general
concerns: {properties: [unique-sequential-limits, totally-disconnected, metrizable, contractible]}
status: lean
lean: TopologyByExample.OrdinalHomotopies.not_nullhomotopic
---
## Statement

Let $X$ have [unique sequential limits](../properties/unique-sequential-limits.md)
and let $u:X\to Y$ be continuous, with $Y$ metric.
Suppose that for some $y\in Y$ the fibre over $y$ is
[totally disconnected](../properties/totally-disconnected.md)
and that all other fibres are [metrizable](../properties/metrizable.md).
No continuous injection of the
[countable ordinals](../spaces/omega-one/index.md) into $X$ is
null-homotopic.

## Proof

For any continuous $g:\omega_1\to X$, the map $u\circ g$ is eventually
constant, say with value $z$ from $\alpha$ onwards. If $z\ne y$, the
map $\beta\mapsto g(\max\{\alpha,\beta\})$ into the metrizable fibre
over $z$ is eventually constant too. Here we use twice the fact that
a continuous map from $\omega_1$ into a metric space is eventually
constant. Indeed, at each positive scale the oscillation must eventually
be smaller than that scale, since otherwise an increasing sequence
of oscillating pairs contradicts continuity at its countable supremum.
Intersect the tails for the scales $1/n$.

Thus every $g$ is eventually constant or eventually in the closed
fibre over $y$. Apply the [fixed tail theorem](ordinal-homotopy-fixed-tail.md)
to a proposed homotopy to a constant, with the unit interval as parameter.
The last map would still be injective on a tail. $\blacksquare$
