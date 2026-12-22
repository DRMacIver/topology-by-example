---
name: A countable power has countable π-character iff the space does
kind: transfer
operator: countable-power
rule: iff-all
property: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.power
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$
has [countable $\pi$-character](../properties/countable-pi-character.md) if and only if $X$ does.

## Proof

*From $X$ to its power.* At a sequence $(x_n)$ choose a countable local
$\pi$-base at each $x_n$. Form cylinders by restricting any finite set of
coordinates to members of the corresponding families. The cylinders are
nonempty and open. There are countably many choices of finite support,
and for each support only countably many choices of restrictions.
Every basic neighbourhood of $(x_n)$ contains such a cylinder.

*From the power to $X$.* For $x\in X$ project a countable local
$\pi$-base at the constant sequence $(x,x,\ldots)$ onto the first
coordinate. The projection is continuous and open, so the images are
nonempty open sets and every neighbourhood of $x$ contains one. $\blacksquare$
