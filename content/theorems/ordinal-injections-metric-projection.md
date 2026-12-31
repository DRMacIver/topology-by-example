---
name: 'Injections of $\omega_1$ are not null-homotopic when a metric projection has one totally disconnected fibre and metrizable fibres otherwise'
kind: general
concerns: {properties: [unique-sequential-limits, totally-disconnected, metrizable, contractible]}
status: lean
lean: TopologyByExample.OrdinalHomotopies.not_nullhomotopic
---
## Statement

Let $X$ be a space with
[unique sequential limits](../properties/unique-sequential-limits.md),
let $Y$ be a metric space, and let $u:X\to Y$ be continuous. Suppose that
for some $y\in Y$ the fibre $u^{-1}(y)$ is
[totally disconnected](../properties/totally-disconnected.md) and all
other fibres of $u$ are [metrizable](../properties/metrizable.md). Then
no continuous injection of the space
[$\omega_1$](../spaces/omega-one/index.md) of countable ordinals into $X$
is homotopic to a constant map.

## Proof

Every continuous map from $\omega_1$ to a metric space is
[eventually constant](../spaces/omega-one/results/eventually-constant.md).
Hence for any continuous $g:\omega_1\to X$ the map $u\circ g$ is
eventually constant, say with value $z$ from $\alpha$ onwards. If
$z\ne y$, then $\beta\mapsto g(\max\{\alpha,\beta\})$ is a continuous map
into the metrizable fibre over $z$, so $g$ is eventually constant too.

Thus every $g$ is eventually constant or eventually in the closed
fibre over $y$. Given a homotopy from a
continuous injection to a constant map, apply the
[fixed tail theorem](ordinal-homotopy-fixed-tail.md) with the unit
interval as $P$. The constant map would agree with the injection on a
tail, which is impossible. $\blacksquare$
