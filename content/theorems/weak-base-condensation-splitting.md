---
name: 'Splitting an uncountable set at condensation points'
kind: general
concerns:
  properties: [weakly-first-countable, hereditarily-paracompact, noetherian]
status: lean
lean: TopologyByExample.RadialMore.Weak.split_large
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [hereditarily paracompact](../properties/hereditarily-paracompact.md).
Assume that all [Noetherian](../properties/noetherian.md) subspaces
are countable and that the intersection $\uparrow x$ of all open
neighbourhoods of each $x$ is countable.
For each $x\in X$ let $B_n(x)$ be a sequence of sets such that every
open neighbourhood of $x$ contains some $B_n(x)$.

Let $A\subseteq X$ be uncountable, with every open cover of $X$ having
a finite subfamily covering $A$. There is a countable family of
uncountable subsets of $A$ such that for each $z\in X$ some member
of the family is disjoint from some $B_n(z)$.

## Proof

The set $H$ of condensation points of $A$ is
[uncountable](weak-base-condensation-points.md).
Some open set $U$ meets $H$ and has $H\setminus\overline U$ nonempty.
Indeed, otherwise $H$ would be Noetherian. To see this, take a cover of
a nonempty $T\subseteq H$ by ambient open sets and choose one member
$U_0$ containing a point $t\in T$. Each point of $T\setminus U_0$
would lie in the closure of every open neighbourhood of $t$.
Thus $T\setminus U_0$ would be
[Noetherian](hereditarily-paracompact-contact.md), hence compact.
Adding $U_0$ to a finite subcover of the remainder proves compactness
of $T$. This would force $H$ to be countable, a contradiction.

Choose $x\in U\cap H$. By
[shrinking at $x$](hereditarily-paracompact-shrinking.md), obtain an
open $V$ containing $x$ with $R=\overline V\setminus U$ Noetherian,
hence countable. Start the family with $A\cap V$ and
$A\setminus\overline U$, both uncountable by the choice of $U$ and $x$.
For $z\in U$ some $B_n(z)$ misses the second set. For
$z\notin\overline V$ some $B_n(z)$ misses the first.

For each remaining $z\in R$, add one uncountable set
$A\setminus B_n(z)$. Such a choice exists since
$\bigcap_n B_n(z)\subseteq{\uparrow z}$ is countable. $\blacksquare$
