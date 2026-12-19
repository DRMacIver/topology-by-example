---
name: From single selections on compact sets to a winning Rothberger strategy
kind: general
concerns:
  properties: [compact, strategically-menger, strategically-rothberger]
status: lean
lean: TopologyByExample.CoverGames.strategic_one_of_compact_selections
---
## Statement

Suppose that $X$ is [strategically Menger](../properties/strategically-menger.md)
and has both of the following properties.

* A closed set $S$ is compact if every open cover of $X$ has a finite
  subfamily whose union has closure containing $S$.
* For each compact $K\subseteq X$ and each sequence of nonempty open
  covers of $X$, one can choose a member of each cover so that the
  chosen sets cover $K$.

Then $X$ is [strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

By the [strategy theorem](rothberger-strategically-menger-implies-strategically-rothberger.md)
it suffices to prove that $X$ is Rothberger. Fix a sequence of nonempty
open covers and partition its indices into infinite blocks, one for each
finite sequence of natural numbers.

Fix a winning strategy for the second player in the Menger game. For
a finite history $h$ let $R(h,\mathcal V)$ be the union of the sets
chosen in response to the next cover $\mathcal V$. The closed set
$$
K_h=\bigcap_{\mathcal V}\overline{R(h,\mathcal V)}
$$
is compact by the first hypothesis.

Build a tree of histories starting with the empty history. At a node
labelled $h$ make single choices in its block covering $K_h$, by the
second hypothesis. The part of $X$ left uncovered by these choices
is closed, hence Lindelöf since $X$ is
[Menger](strategically-menger-implies-menger.md) and therefore
[Lindelöf](menger-implies-lindelof.md). This remainder is covered by
the open sets $X\setminus\overline{R(h,\mathcal V)}$. Take countably
many such covers $\mathcal V$ witnessing this, and let the children
of the node correspond to extending $h$ by each of them. Repeat or
add arbitrary covers as needed to index the children by $\mathbb N$.

If a point lay outside the choices in every block, we could descend
the tree, always choosing a child whose corresponding response misses
the point. This would defeat the strategy. Thus the choices cover
$X$. $\blacksquare$
