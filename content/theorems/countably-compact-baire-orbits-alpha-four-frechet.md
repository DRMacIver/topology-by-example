---
name: 'The Fréchet property on open orbits in a countably compact Baire space'
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, countably-compact, baire, t2, sequential, alpha-4]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.frechet
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.frechet X t h1 h2 (.inr ⟨h3, h4, h5⟩) h6 h7"
---
## Statement

Let $X$ be [countably compact](../properties/countably-compact.md),
[Baire](../properties/baire.md) and [Hausdorff](../properties/t2.md),
with [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ is [sequential](../properties/sequential.md) and has
[$\alpha_4$](../properties/alpha-4.md), then it is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Each orbit is closed, so it inherits sequentiality. It also
inherits $\alpha_4$. The [group structure on the orbit](open-abelian-orbits-sequential-division.md)
has sequentially continuous division, giving the
[Fréchet property](alpha-four-sequential-division.md) there.
If $x\in\overline A$, then in its open orbit $O$ it belongs to
the closure of $A\cap O$. A sequence in this intersection
converging to $x$ in $O$ also converges to $x$ in $X$.
$\blacksquare$
