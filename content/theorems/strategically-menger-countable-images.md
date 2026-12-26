---
name: A countable image criterion for strategically Menger spaces
kind: general
concerns:
  properties: [strategically-menger, lindelof]
status: lean
lean: TopologyByExample.CoverGames.countable_range_of_finite_images
---
## Statement

Let $X$ be [strategically Menger](../properties/strategically-menger.md)
and let $f:X\to Y$ be a function into a set $Y$.
Suppose the inverse image of each finite subset of $Y$ is a $G_\delta$,
a countable intersection of open sets. Suppose also that $f[A]$ is
finite whenever $A\subseteq X$ is covered by the closures of finitely
many members of each nonempty open cover of $X$. Then $f[X]$ is
countable.

## Proof

Fix a winning strategy for the second player in the Menger game.
We shall retain countably many possible next covers at each finite
history and obtain a countable tree of plays.

*The values at a node.* After a finite history $s$ of covers, write
$R(s,\mathcal U)$ for the union of the strategy's reply to a new
nonempty open cover $\mathcal U$. Put
$$K_s=\bigcap_{\mathcal U}\overline{R(s,\mathcal U)},\qquad
E_s=f[K_s].$$
Each reply is finite, so the closures of the chosen sets cover $K_s$.
Consequently $E_s$ is finite.

*The successors.* Repeating any nonempty open cover at every turn
gives a countable subcover, so $X$ is [Lindelöf](../properties/lindelof.md).
Now $X\setminus f^{-1}[E_s]$ is a countable union of closed subsets
of $X$, hence Lindelöf. This set misses $K_s$, so it is covered by the
open sets $X\setminus\overline{R(s,\mathcal U)}$. Retain countably many
covers $\mathcal U$ giving such a subcover, adjoining the cover $\{X\}$
to ensure at least one choice.

*The tree.* Start with the empty history and extend each history by
the retained choices. There are only countably many nodes. If some
$f(x)$ lay outside every $E_s$ on this tree, at each turn the first
player could choose a retained cover whose reply misses $x$. This
would defeat the strategy. Thus the finite sets $E_s$ together cover
$f[X]$. $\blacksquare$
