---
name: Open orbits and the absence of closed points imply resolvability
kind: implication
hypotheses: [open-orbits, ~has-closed-point]
conclusion: resolvable
status: lean
lean: TopologyByExample.OpenOrbitsSpace.resolvable_of_noClosed
---
## Statement

Every space with [open homeomorphism orbits](../properties/open-orbits.md)
and no [closed points](../properties/has-closed-point.md) is
[resolvable](../properties/resolvable.md).

## Proof

For each $x$ choose $z\ne x$ in $\overline{\{x\}}$. The orbit of $z$
is an open neighbourhood of $z$, so it contains $x$. Take a
homeomorphism $f$ carrying $z$ to $x$. Then
$x=f(z)\in\overline{\{f(x)\}}$ and $f(x)\ne x$. Thus in the
[specialisation preorder](../glossary/specialisation-preorder.md)
every principal upper set $\uparrow x$ contains a point other than $x$.

Give the same set the topology of all upper sets. Each point $x$ has
$\uparrow x$ as its least open neighbourhood, so this topology has
[countable $\pi$-character](../properties/countable-pi-character.md)
and no isolated points. Consequently it has
[two disjoint dense sets](countable-pi-character-crowded-implies-resolvable.md).
They are dense in the original topology because every original open set
is an upper set. $\blacksquare$
