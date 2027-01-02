---
name: '$G_\delta$ points from countable compact subsets and $\alpha_2$ under PFA'
kind: implication
hypotheses: [frechet-urysohn, t1, alpha-2, compact-sets-countable]
conclusion: gdelta-points
axioms: [pfa]
status: lean
lean: TopologyByExample.Alpha.gdeltaPoints_of_pfa_countableCompacta
lean_proof: "@TopologyByExample.Alpha.gdeltaPoints_of_pfa_countableCompacta X t h1 h2 h3 a1 h4"
---
## Statement

Under the [Proper Forcing Axiom](../axioms/pfa.md), every
[Fréchet–Urysohn](../properties/frechet-urysohn.md) T₁ space with
[$\alpha_2$](../properties/alpha-2.md) and
[only countable compact subsets](../properties/compact-sets-countable.md)
has [$G_\delta$ points](../properties/gdelta-points.md).

## Proof

Suppose $\{x\}$ is not $G_\delta$. By the
[relative separation theorem](pfa-alpha-2-relative-pseudocharacter.md)
with $Y=X\setminus\{x\}$, there is an uncountable $D\subseteq Y$
such that each neighbourhood of $x$ contains all but finitely many
points of $D$. Then $D\cup\{x\}$ is compact. In any open cover one
member containing $x$ leaves only finitely many points to cover.
This contradicts countability of compact subsets. $\blacksquare$
