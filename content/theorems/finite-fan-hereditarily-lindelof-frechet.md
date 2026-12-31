---
name: 'Finite-dimensional pseudoradial hereditarily Lindelöf $R_0$ spaces with countable fan tightness are Fréchet–Urysohn'
kind: implication
hypotheses: [finite-dimensional, r0, pseudoradial, hereditarily-lindelof, countable-fan-tightness]
conclusion: frechet-urysohn
status: lean
lean: TopologyByExample.FanTightness.frechet_dimensional
---
## Statement

Every [finite-dimensional](../properties/finite-dimensional.md),
[$R_0$](../properties/r0.md),
[pseudoradial](../properties/pseudoradial.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space
with [countable fan tightness](../properties/countable-fan-tightness.md)
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Given $x\in\overline A$, choose an ultrafilter $p$ containing $A$
and converging to $x$. By $R_0$, the closures of two singletons
are equal or disjoint. Only finitely many distinct point closures
occur among the limits of $p$. Indeed, suppose $\dim X\le d$ and take $d+2$
pairwise disjoint such closures. The complements of the unions of
$d+1$ of them cover $X$. Shrink this cover to one with at most $d+1$
members at each point. Each closure stays in the one member that can
meet it, so every member is a neighbourhood of a limit of $p$ and
belongs to $p$. But the $d+2$ members have empty intersection.

Remove the finitely many closures different from $\overline{\{x\}}$.
The resulting open neighbourhood of $x$ contains a
[limit of $p$ approached by a sequence in $A$](finite-fan-filter-limits.md),
since every subspace is Lindelöf. This limit is indistinguishable
from $x$, so the same sequence converges to $x$. $\blacksquare$
