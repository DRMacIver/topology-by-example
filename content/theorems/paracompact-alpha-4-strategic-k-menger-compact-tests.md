---
name: 'Testing the $\alpha$-properties on compact subspaces of paracompact strategically $k$-Menger spaces with $\alpha_4$'
kind: general
concerns:
  properties: [paracompact, strategically-k-menger, compact, alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.AlphaSpread.game_of_compact
---
## Statement

Let $X$ be [paracompact](../properties/paracompact.md),
[strategically $k$-Menger](../properties/strategically-k-menger.md)
and have [$\alpha_4$](../properties/alpha-4.md).
For each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md) and
[$\alpha_3$](../properties/alpha-3.md), if every
[compact](../properties/compact.md) subspace has the property, so does $X$.

## Proof

Fix a sequence of countably infinite sets $S_n$ converging to $x$, pairwise
disjoint when required. The
[absorption theorem](alpha-4-strategic-k-menger-absorption.md) gives a
set $V$ containing $x$ and all but finitely many points of each $S_n$, such
that every open cover of $X$ has a finite subfamily covering $V$.

The closure of $V$ is compact. To see this, extend a cover of
$\overline V$ by ambient open sets to one of $X$ by adding
$X\setminus\overline V$. Take a locally finite open refinement.
Cover $X$ by neighbourhoods each meeting only finitely many members
of the refinement. Finitely many such neighbourhoods cover $V$,
so only finitely many members of the refinement meet $V$. These
cover $\overline V$ since every open set meeting $\overline V$ meets
$V$. Their corresponding original sets give the required subcover.

Apply the chosen property in $\overline V$ to the sets
$S_n\cap\overline V$. Each omits only finitely many points of $S_n$, so
the required intersection or almost containment conclusions hold for
$S_n$ too. $\blacksquare$

Conversely, each of these properties is
[hereditary](alpha-properties-hereditary.md), so passes from $X$ to its
compact subspaces.
