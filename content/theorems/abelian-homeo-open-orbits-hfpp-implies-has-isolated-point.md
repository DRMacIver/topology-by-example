---
name: The homeomorphism fixed-point property forces an isolated point for abelian groups with open orbits
kind: implication
hypotheses: [abelian-homeomorphism-group, open-orbits, homeomorphism-fixed-point-property]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.HomeoGroups.hasIsolatedPoint_of_abelian_openOrbits_hfpp
---
## Statement

A space with an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
[open orbits](../properties/open-orbits.md) and the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
has an [isolated point](../properties/has-isolated-point.md).

## Proof

A singleton orbit gives an isolated point. Otherwise, on each orbit
choose a point $x$ and a homeomorphism $f$ moving $x$. Then $f$ moves
every point of this orbit, since for any homeomorphism $g$ we have
$f(g(x))=g(f(x))\ne g(x)$.

Apply each chosen homeomorphism on its own orbit. The orbits are
invariant under every homeomorphism and form an open partition, so
this gives a homeomorphism with inverse obtained by applying the
respective inverses. It has no fixed point, a contradiction. $\blacksquare$
