---
name: 'Projections with small gaps give a countable set meeting every nonempty regular open set'
kind: general
concerns:
  properties: [countable-spread, countable-sets-closed, second-countable, semiregular]
status: lean
lean: TopologyByExample.SplitLuzin.meets_regular_open
---
## Statement

Let $X$ have [countable spread](../properties/countable-spread.md)
with [all countable sets closed](../properties/countable-sets-closed.md).
Suppose $p:X\to Y$ is continuous into a
[second-countable space](../properties/second-countable.md), with
the following properties.

* The inverse image of every nowhere dense subset of $Y$ is countable.
* For each open $U\subseteq X$ the set
  $p^{-1}(\overline{p(U)})\setminus U$ is countable.

Then some countable $D\subseteq X$ meets
$\operatorname{int}\overline U$ for every nonempty open $U$.

## Proof

The set $I$ of isolated points is discrete and hence countable.
Thus $P=X\setminus I$ is open. Every nonempty open subset of $P$
is uncountable, since in a countable open set one can isolate any
point by deleting all the others. Take a countable subset of $P$
whose image is dense in $p(P)$ and adjoin $I$ to obtain $D$.

Let $U$ be nonempty and open. If $U$ meets $I$ we are done. Otherwise
$U\subseteq P$ is uncountable, so $W=\operatorname{int}\overline{p(U)}$
is nonempty by the first hypothesis. It meets $p(U)$ and hence
$p(P)$. The open set $P\cap p^{-1}(W)$ therefore meets $D$.
Its difference from $\overline U$ is open and countable by the
second hypothesis, so is empty. Thus $D$ meets
$\operatorname{int}\overline U$. $\blacksquare$
