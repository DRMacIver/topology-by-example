---
name: 'From $\alpha_{1.5}$ to $\alpha_1$ on open orbits in a countably compact Baire space'
kind: implication
hypotheses: [open-orbits, abelian-homeomorphism-group, countably-compact, baire, t2, alpha-1-5]
conclusion: alpha-1
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.one
lean_proof: "@TopologyByExample.Alpha.SemitopologicalGroups.CechOrCountablyCompactBaire.one X t h1 h2 (.inr ⟨h3, h4, h5⟩) h6"
---
## Statement

Let $X$ be [countably compact](../properties/countably-compact.md),
[Baire](../properties/baire.md) and [Hausdorff](../properties/t2.md),
with [open orbits](../properties/open-orbits.md) and an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
If $X$ has [$\alpha_{1.5}$](../properties/alpha-1-5.md), then it has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Each orbit inherits $\alpha_{1.5}$ and admits
[sequential division](open-abelian-orbits-sequential-division.md),
so it has [$\alpha_1$](alpha-half-sequential-division.md).
For any countably infinite sets converging to $x$, intersect each
with the open orbit of $x$. This removes only finitely many points
from each set. An amalgamation inside the orbit therefore works in $X$.
$\blacksquare$
