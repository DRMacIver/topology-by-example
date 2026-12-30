---
name: Fréchet convergence in finite-dimensional hereditarily Lindelöf spaces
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
occur among the limits of $p$. Indeed, if $\dim X\le d$, any $d+2$
pairwise disjoint such closures admit
[open expansions with empty intersection](finite-dimensional-compact-filter-limits.md),
whereas all these open sets belong to $p$.

Remove the finitely many closures different from $\overline{\{x\}}$.
The resulting open neighbourhood of $x$ contains a
[limit of $p$ approached by a sequence in $A$](finite-fan-filter-limits.md),
since every subspace is Lindelöf. This limit is indistinguishable
from $x$, so the same sequence converges to $x$. $\blacksquare$
