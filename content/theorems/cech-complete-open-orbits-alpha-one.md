---
name: 'From $\alpha_4$ to $\alpha_1$ on open orbits of a Čech-complete space'
kind: implication
hypotheses: [cech-complete, abelian-homeomorphism-group, open-orbits, alpha-4]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.one_of_cech
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.one_of_cech X t h1 h2 h3 h4"
---
## Statement

Let $X$ be [Čech complete](../properties/cech-complete.md) with
[open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ has [$\alpha_4$](../properties/alpha-4.md), it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Each orbit inherits $\alpha_4$. It is a
[topological group of pointwise countable type](cech-complete-abelian-orbit-groups.md),
so it has [$\alpha_1$](alpha-4-pointwise-countable-type-group-implies-alpha-1.md).
Given countably infinite sets converging to $x$, restrict each to
the open orbit of $x$. The restriction removes only finitely many
points per set, so an amalgamation inside this orbit works in $X$.
$\blacksquare$
