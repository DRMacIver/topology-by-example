---
name: 'Countable π-character and the index set'
order: 7
status: lean
lean: TopologyByExample.RayPowers.pi_character_iff
---
## Statement

The power $X$ has [countable $\pi$-character](../../../properties/countable-pi-character.md)
if and only if $I$ is countable.

## Proof

*Countably many coordinates.* The [countable local bases](first.md)
can themselves be used as local $\pi$-bases.

*Countable $\pi$-character forces countability.* Fix $a<b$ and take a
countable local $\pi$-base at the constant point $b$. Inside each
member choose a [cylinder](cylinders.md), with finite support $F$
depending on that member. For each $i$ some member lies inside
$\{x\mid x_i\ge b\}$. Its chosen support must contain $i$, since
otherwise the coordinate $i$ could be set to $a$ in that cylinder.
The supports therefore cover $I$. $\blacksquare$
