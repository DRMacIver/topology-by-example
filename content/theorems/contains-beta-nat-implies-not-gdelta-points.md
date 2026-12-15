---
name: An embedded $\beta\mathbb N$ has a point that is not a $G_\delta$
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~gdelta-points
status: lean
lean: TopologyByExample.ContainsBetaNat.not_points
---
## Statement

A space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md) cannot have [every point a $G_\delta$](../properties/gdelta-points.md).

## Proof

If each singleton were a $G_\delta$, this would remain true in the embedded
copy. The latter is compact Hausdorff, so it would be
[first countable](countably-compact-regular-gdelta-points-implies-first-countable.md),
and hence [Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md) and
[radial](frechet-urysohn-implies-radial.md). This
[is impossible](contains-beta-nat-implies-not-radial.md). $\blacksquare$
