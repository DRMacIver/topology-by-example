---
name: Lindelöfness from countable extent in $T_D$ $d$-spaces with finitely many orbits
kind: implication
hypotheses: [t-d, d-space, finitely-many-orbits, meta-lindelof, countable-extent]
conclusion: lindelof
status: lean
lean: TopologyByExample.LocallyClosedOrbits.lindelof
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[$T_D$](../properties/t-d.md) [$d$-space](../properties/d-space.md)
with [finitely many orbits](../properties/finitely-many-orbits.md)
and [countable extent](../properties/countable-extent.md)
is [Lindelöf](../properties/lindelof.md).

## Proof

Choose a point-countable open refinement of a given open cover.
By Zorn's lemma take a maximal set $D$ of closed points meeting each
member of the refinement at most once. Unions of chains preserve this
condition.

Every $x$ has a neighbourhood missing $D\setminus\{x\}$, obtained by
deleting at most one closed point from a refinement member containing
$x$. Thus $D$ is closed discrete and hence countable. Only countably
many refinement members meet $D$. By maximality they cover all closed
points, so they cover the whole space since every point has a
[closed specialisation](locally-closed-orbit-closed-point.md).
Taking one original member above each gives a countable subcover.
$\blacksquare$
