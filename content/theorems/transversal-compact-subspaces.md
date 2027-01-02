---
name: 'Compact tests for the dichotomies under countable paracompactness'
kind: general
concerns:
  properties: [countably-paracompact, strategically-k-menger, compact, full-transversal-dichotomy, partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.strategic_countablyParacompact
---
## Statement

In a [countably paracompact](../properties/countably-paracompact.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md)
space $X$, compact subspaces
[cover convergence on countable sets](transversal-full-subspaces.md).

## Proof

The [game gives a family covering convergence](transversal-game-subspaces.md)
whose members are covered by finitely many members of any open
cover of $X$. We show that the closure of each such member $V$ is
compact.

*Countable covers.* Extend a countable open cover of $\overline V$
to $X$ by taking ambient open sets and adding
$X\setminus\overline V$. Choose a locally finite open refinement.
Cover $X$ by open neighbourhoods meeting only finitely many members
of the refinement. Finitely many of these neighbourhoods cover $V$.
Thus only finitely many members of the refinement meet $V$. They
cover $\overline V$, since an open set meeting $\overline V$ meets
$V$. The corresponding original sets give the required finite
subcover.

*Arbitrary covers.* The space is [Lindelöf](../properties/lindelof.md).
Indeed, if an open cover lacks a finite subcover, its finite unions
form a $k$-cover. Against the constant play of that $k$-cover a
winning strategy selects countably many unions covering $X$.
Expanding them gives a countable subcover. Hence $\overline V$ is
Lindelöf, and the countable case gives compactness. Replacing the
original members by their closures preserves the covering condition. $\blacksquare$
