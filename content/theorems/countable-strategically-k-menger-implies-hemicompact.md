---
name: 'A $k$-Menger strategy on a countable space gives hemicompactness'
kind: implication
hypotheses: [countable, strategically-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemi_of_countable_strategicallyKMenger
---
## Statement

Every [countable](../properties/countable.md)
[strategically $k$-Menger](../properties/strategically-k-menger.md) space
is [hemicompact](../properties/hemicompact.md).

## Proof

Fix a winning strategy for the second player. After a finite history
$h$, let $A_h$ be the set of points that the next response covers
whatever $k$-cover the first player presents.

Every open cover of $X$ has a finite subfamily covering $A_h$. Indeed,
if no finite subfamily covers $X$, the finite unions of cover members
form a $k$-cover. The strategy selects finitely many such unions, and
their constituent sets cover $A_h$.

The space is $\sigma$-compact since it is countable. The
[compact bound theorem](compact-bounds-strategic-sigma-compact.md)
therefore gives a compact set $K_h$ containing $A_h$.

Starting with the empty history, build a tree of plays. At each history
$h$ in the tree, retain one next move for each $x\notin K_h$ that makes
the response miss $x$. Such a move exists since $x\notin A_h$. There
are only countably many points to consider, so the tree of finite
histories is countable.

Suppose a compact set $C$ lay in none of the sets $K_h$ on this tree.
At each turn the first player could choose a point in $C\setminus K_h$
and play the retained move for that point. No selected member would ever
contain $C$, contrary to the winning strategy. Thus the sets $K_h$ are
cofinal among compact subsets. $\blacksquare$
