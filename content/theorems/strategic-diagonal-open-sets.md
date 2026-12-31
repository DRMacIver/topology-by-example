---
name: 'Strategically Menger spaces with a $G_\delta$-diagonal have at most $\mathfrak c$ open sets'
kind: general
concerns: {properties: [strategically-menger, gdelta-diagonal, weight-at-most-c]}
status: lean
lean: TopologyByExample.GDeltaSpace.opens_of_strategic
---
## Statement

A [strategically Menger](../properties/strategically-menger.md)
space $X$ with a [$G_\delta$-diagonal](../properties/gdelta-diagonal.md)
has at most $\mathfrak c$ open sets.

## Proof

Fix a winning strategy for the second player in the Menger game.
As in the [hereditary Lindelöfness argument](strategic-diagonal-hereditarily-lindelof.md),
take a countable family $\mathcal N$ of closed sets separating ordered pairs,
closed under finite intersections and containing $X$.

Given an open set $U$, construct a tree of finite words in $\mathcal N$.
At the root attach the empty play. At a node with its attached play,
allow a child labelled $N\in\mathcal N$ if there exists an open cover
to which the strategy now responds with sets whose union lies in
$U\cup(X\setminus N)$. Choose one such cover and attach the extended
play to that child. Only the tree of labels is needed to recover $U$.

Indeed, if $x\in U$, at any node the first player can offer $U$ together
with the complements of members of $\mathcal N$ containing $x$. These
sets cover $X$. Intersect the finitely many members of $\mathcal N$
whose complements are selected, taking $X$ if there are none. This
gives an allowed label containing $x$. We can therefore follow an
infinite branch all of whose labels contain $x$.

Conversely, the attached plays along such a branch give one play.
Every response misses $x$ if $x\notin U$, contradicting the winning
strategy. Thus the points lying in every label along some infinite branch
are precisely the points of $U$. A countable alphabet has only countably
many finite words, so there are at most $\mathfrak c$ such trees.
$\blacksquare$
