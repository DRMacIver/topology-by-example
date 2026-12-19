---
name: Covering strategies from relatively open pieces
kind: general
concerns:
  properties: [countably-metacompact, lindelof, strategically-menger, strategically-rothberger]
status: lean
lean: TopologyByExample.CoverGames.strategic_of_relative_selections
---
## Statement

Let $X$ be [Lindelöf](../properties/lindelof.md) and
[countably metacompact](../properties/countably-metacompact.md).
Suppose each nonempty closed set $A$ has a nonempty relatively open
part that can be covered by finitely many members of any open cover
of $X$. Then $X$ is [strategically Menger](../properties/strategically-menger.md).

If one member of each cover suffices, then $X$ is
[strategically Rothberger](../properties/strategically-rothberger.md).

## Proof

Work with the appropriate selection size throughout. Call a set $F$
*winnable* if the second player can ensure that the chosen members
cover $F$ when the first player presents open covers of $X$.
A countable union of winnable sets is winnable, by dividing the
turns into countably many disjoint infinite subsequences and playing
the individual strategies in parallel.

Consider the open sets $U$ for which every closed subset of $X$
contained in $U$ is winnable. These open sets are closed under unions
of chains. Indeed, let a nonempty closed set $F$ lie in such a union.
By Lindelöfness take a sequence of chain members $U_n$ covering $F$.
Take a point-finite open refinement $\mathcal V$ of the countable
cover by $U_n\cup(X\setminus F)$. For each $V\in\mathcal V$ choose
$i(V)$ with $V\cap F\subseteq U_{i(V)}$.

The closed sets
$$F_n=F\setminus\bigcup\{V\in\mathcal V:i(V)>n\}$$
cover $F$ by point-finiteness. Each $F_n$ lies in
$U_0\cup\cdots\cup U_n$, which belongs to the chain. Thus all
$F_n$ are winnable, hence so is $F$.

By Zorn's lemma take a maximal such $U$. If $A=X\setminus U$ were
nonempty, take an open $W$ with $W\cap A$ as in the hypothesis.
For any closed $F\subseteq U\cup W$, first cover $W\cap A$ by a
permitted selection. The uncovered part of $F$ is closed in $X$
and contained in $U$, so one can win on it in the remaining turns.
This contradicts maximality of $U$. Hence $U=X$ and $X$ itself is
winnable. $\blacksquare$
