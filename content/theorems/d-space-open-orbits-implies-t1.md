---
name: $d$-spaces with open homeomorphism orbits are T₁
kind: implication
hypotheses: [d-space, open-orbits]
conclusion: t1
status: lean
lean: TopologyByExample.t1Space_of_dSpace_openOrbits
---
## Statement

Every [$d$-space](../properties/d-space.md) with
[open homeomorphism orbits](../properties/open-orbits.md)
is [T₁](../properties/t1.md).

## Proof

Write $x\le y$ if every open neighbourhood of $x$ contains $y$.
This is a partial order since a $d$-space is T₀. Every nonempty
chain is directed and has a supremum. Thus for each $x$, Zorn's
lemma applied to the points above $x$ gives a maximal point
$m\ge x$. The orbit of $x$ is an open neighbourhood of $x$, so
it contains $m$. As homeomorphisms preserve the order, $x$ is
maximal too. Every point is therefore maximal, so the closure
of each singleton is the singleton itself. $\blacksquare$
