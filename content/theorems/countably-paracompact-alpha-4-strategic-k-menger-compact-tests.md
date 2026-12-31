---
name: 'Compact tests in the $k$-Menger game under countable paracompactness'
kind: general
concerns:
  properties: [countably-paracompact, strategically-k-menger, compact, countably-compact, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.game_of_closed_countable
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md),
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and have [$\alpha_4$](../properties/alpha-4.md). Suppose every closed
[countably compact](../properties/countably-compact.md) subspace of
$X$ is [compact](../properties/compact.md). For each of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md) and
[$\alpha_3$](../properties/alpha-3.md), it suffices to verify the
property on the compact subspaces.

## Proof

Given a sequence of countably infinite sets converging to $x$, the
[absorption theorem](alpha-4-strategic-k-menger-absorption.md) gives
a set $V$ containing $x$ and all but finitely many points of each row.
Every open cover of $X$ has a finite subfamily covering $V$.

The closure of $V$ is countably compact. Indeed, extend a countable
cover of $\overline V$ by ambient open sets to one of $X$ by adding
$X\setminus\overline V$. Take a locally finite open refinement.
Cover $X$ by neighbourhoods meeting only finitely many members of
the refinement. Finitely many such neighbourhoods cover $V$, so
only finitely many members of the refinement meet $V$. These cover
$\overline V$, since any open set meeting $\overline V$ meets $V$.
The corresponding members of the original cover therefore suffice.

Thus $\overline V$ is compact by hypothesis. Truncate each row to
$\overline V$ and apply the given property there. Each row loses
only finitely many points, so the resulting set still witnesses
the required property for the original rows. $\blacksquare$
