---
name: Open orbits and a torsion homeomorphism group imply R₀
kind: implication
hypotheses: [open-orbits, torsion-homeomorphism-group]
conclusion: r0
status: lean
lean: TopologyByExample.r0Space_of_openOrbits_torsion
---
## Statement

A space with [open orbits](../properties/open-orbits.md) and a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [R₀](../properties/r0.md).

## Proof

Suppose every open neighbourhood of $y$ contains $x$. Since the orbit
of $y$ is open, there is a homeomorphism $h$ carrying $y$ to $x$.
Choose $n>0$ with $h^n$ equal to the identity. Applying the successive
powers of $h$ to the neighbourhood relation shows that every open set
containing $h^i(y)$ also contains $h^{i+1}(y)$. Thus every open
neighbourhood of $x=h(y)$ contains $h^n(y)=y$, as required. $\blacksquare$
