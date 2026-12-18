---
name: The open extension has countable π-character iff the space does
kind: transfer
operator: open-extension
rule: iff-all
property: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.openExtension
---
## Statement

The [open extension](../operators/open-extension.md) $X^{\triangledown}$ has
[countable $\pi$-character](../properties/countable-pi-character.md) if and only if $X$ does.

## Proof

*From $X$ to the extension.* At each point of $X$ a countable local
$\pi$-base in $X$ remains a local $\pi$-base in $X^{\triangledown}$ because $X$ is open
there. At the new point the whole space alone forms a local $\pi$-base,
since it is the only neighbourhood of that point.

*From the extension to $X$.* At each point of $X$ take a countable local
$\pi$-base in $X^{\triangledown}$ and keep the members lying in $X$. Every open
neighbourhood in $X$ is open in $X^{\triangledown}$, so it contains a retained member. $\blacksquare$
