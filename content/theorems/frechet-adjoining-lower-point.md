---
name: 'Adding a point below a subset preserves the Fréchet–Urysohn property'
kind: general
concerns:
  properties: [frechet-urysohn]
status: lean
lean: TopologyByExample.UnderSet.frechet
---
## Statement

Let $D$ be any subset of a [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space $X$. [Add a point](weak-base-adjoining-lower-point.md) $p$ whose
open neighbourhoods have the form $\{p\}\cup U$ for $U$ open in $X$
and containing $D$. The new space is Fréchet–Urysohn.

## Proof

The old space is open, so the old points retain their selection
property. Suppose $p$ belongs to the closure of $S$ and $p\notin S$.
Then $D$ meets the closure of $S$ in $X$. Otherwise the complement
of that closure, together with $p$, would be a neighbourhood missing
$S$. Choose a point of this intersection and a sequence from $S$
converging to it. Each neighbourhood of $p$ is also a neighbourhood
of that point, so the sequence converges to $p$. $\blacksquare$
