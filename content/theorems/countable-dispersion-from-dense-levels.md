---
name: 'A continuous real function with a dense set of countable levels and all levels totally disconnected gives a countable dispersion set'
kind: general
concerns: {properties: [has-countable-dispersion-set, totally-disconnected]}
status: lean
lean: TopologyByExample.DispersionLevels.from_levels
---
## Statement

Let $X$ be a space and $h:X\to\mathbb R$ a continuous function such that
$h^{-1}(r)$ is countable for a dense set of real numbers $r$. Suppose
that there is a countable set $E\subseteq\mathbb R$ such that $h^{-1}(r)$ is
[totally disconnected](../properties/totally-disconnected.md) for
$r\notin E$ and has a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
for $r\in E$. Then $X$ has a countable dispersion set.

## Proof

Choose a countable dense set $D\subseteq\mathbb R$ of values with
countable fibres. Delete $h^{-1}(D)$ together with a countable
dispersion set of $h^{-1}(r)$ for each $r\in E$. This deletes only countably many points.

The image under $h$ of a connected subset of the remainder is a connected
subset of $\mathbb R$ missing $D$. If it contained two different
values it would contain the entire interval between them. It thus
lies in one level, where the remaining set is totally disconnected,
and so has at most one point. $\blacksquare$
