---
name: T₀ spaces with open orbits and no closed points are ω-resolvable
kind: implication
hypotheses: [open-orbits, t0, ~has-closed-point]
conclusion: omega-resolvable
status: lean
lean: TopologyByExample.OpenOrbitsSpace.omegaResolvable_of_noClosed
---
## Statement

Every [T₀](../properties/t0.md) space with
[open homeomorphism orbits](../properties/open-orbits.md)
and no [closed points](../properties/has-closed-point.md) is
[ω-resolvable](../properties/omega-resolvable.md).

## Proof

The [proof of resolvability](open-orbits-no-closed-point-implies-resolvable.md)
shows that for every $x$ there is a distinct $y$ with $x\le y$ in the
[specialisation preorder](../glossary/specialisation-preorder.md).
By T₀ this is a partial order, so $x<y$. Hence every nonempty upper set
is infinite, since a finite one would have a maximal element.

In the topology of upper sets each point has a least open neighbourhood.
By the [criterion at countable $\pi$-character](omega-resolvable-countable-pi-character-test.md)
this topology has a sequence of pairwise disjoint dense sets. These are
dense in the original topology too, since every original open set is an
upper set. $\blacksquare$
