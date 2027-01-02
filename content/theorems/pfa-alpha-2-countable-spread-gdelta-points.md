---
name: '$G_\delta$ points in Fréchet–Urysohn $\alpha_2$ spaces of countable spread under PFA'
kind: implication
hypotheses: [frechet-urysohn, unique-sequential-limits, countable-spread, alpha-2]
conclusion: gdelta-points
axioms: [pfa]
status: lean
lean: TopologyByExample.Alpha.gdeltaPoints_of_pfa_countableSpread
lean_proof: "@TopologyByExample.Alpha.gdeltaPoints_of_pfa_countableSpread X t h1 h2 h3 h4 a1"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[Fréchet–Urysohn](../properties/frechet-urysohn.md) space of
[countable spread](../properties/countable-spread.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [$\alpha_2$](../properties/alpha-2.md) has
[$G_\delta$ points](../properties/gdelta-points.md).

## Proof

At a point $x$ whose singleton is not $G_\delta$, the
[closed copy theorem](pfa-alpha-2-closed-one-point-obstruction.md)
gives an uncountable set $D$ disjoint from $\{x\}$ such that
$F\cup\{x\}$ is closed for every $F\subseteq D$.
Intersecting these closed sets with $D$ shows that every subset of
$D$ is relatively closed. Thus $D$ is discrete, contrary to
countable spread. $\blacksquare$
