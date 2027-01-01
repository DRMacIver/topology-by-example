---
name: 'Compact traces of a strategy in the $k$-Menger game'
kind: general
concerns:
  properties: [strategically-k-menger, compact]
status: lean
lean: TopologyByExample.CoverGames.relative_cofinal_on
---
## Statement

Call a subset $V\subseteq X$ *relatively compact in the cover sense*
if every open cover of $X$ has a finite subfamily covering $V$.

Let $X$ be [strategically $k$-Menger](../properties/strategically-k-menger.md)
and $D\subseteq X$ countable. There is a sequence $(V_n)$ of relatively
compact sets in this sense such that for every compact $K\subseteq X$
some $V_n$ contains $K\cap D$.

## Proof

Fix a winning strategy for the second player. For a finite history
$s$ of legal covers, let $V(s)$ consist of the points covered by
the response to **every** possible next cover at $s$.

*Relative compactness.* Take an open cover of $X$. If it has a finite
subcover, there is nothing to prove. Otherwise the finite unions of
its members form a $k$-cover. Each compact set lies in such a union,
and no such union is $X$. Present this cover after $s$. The finite
answer covers $V(s)$, and only finitely many of the original open
sets occur in that answer.

*Countably many histories.* Start with the empty history. For each
history $s$ retained and each $y\in D\setminus V(s)$, retain one
extension by a cover for which the answer misses $y$. Each level
of the resulting tree is countable. List the sets $V(s)$ over the
tree, allowing repetitions.

If a compact $K$ violates the conclusion, at each retained history
$s$ one can choose $y\in(K\cap D)\setminus V(s)$ and move to the
extension retained for $y$. This play defeats the strategy since
no chosen open set contains $K$. $\blacksquare$
