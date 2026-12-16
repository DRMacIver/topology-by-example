---
name: The uniform-height cone has countable π-character iff its base does
kind: transfer
operator: uniform-cone
rule: iff-all
property: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.uniformCone
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ has
[countable $\pi$-character](../properties/countable-pi-character.md) if and only if $X$ does.

## Proof

*From the base to the cone.* The interval $(0,1]$ is first countable.
Thus the open cylinder $X\times(0,1]$ has countable $\pi$-character
by the [product theorem](product-countable-pi-character.md). Its local
$\pi$-bases work in the cone as well. At the apex use the strips consisting
of the apex and all points of height less than $1/(n+1)$ for $n\in\mathbb N$.
These form a countable neighbourhood base.

*From the cone to the base.* At each point of the cylinder keep only the
members of a countable local $\pi$-base lying in the cylinder. These suffice
because the cylinder is open. Projecting to the
[first factor](product-countable-pi-character-first-factor.md)
gives countable $\pi$-character on $X$. $\blacksquare$
