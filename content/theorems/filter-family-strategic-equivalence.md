---
name: Single and finite choices meeting every filter in a family
kind: general
concerns:
  properties: [rothberger, strategically-menger, strategically-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Selection.filter_strategic_iff
---
## Statement

Let $(\mathcal F_y)_{y\in Y}$ be a family of filters on a set $X$.
We allow the improper filter. A family meets a filter if some set
in the family belongs to the filter.
Let $D$ be a family of subsets of $X$ closed under binary intersections.
In each of countably many turns the first player offers a nonempty
subfamily of $D$ meeting every $\mathcal F_y$. The second player
wins if the family of all sets selected meets every $\mathcal F_y$.

The second player has a winning strategy for selecting one member per
turn exactly when there is a winning strategy for finite selections
and single choices suffice for every sequence of offers given in advance.

## Proof

*Sufficiency.* For $U\in D$ put $B_U=\{y:U\in\mathcal F_y\}$. Closure under
intersections and upward closure of each filter give
$B_U\cap B_V=B_{U\cap V}$. Thus the $B_U$ together with $Y$ form
a base for a topology on $Y$. Every proper open neighbourhood admits
a refinement by a $B_U$.

Meeting all the filters means covering $Y$ by these labelled sets.
[Pass to ordinary open covers](labelled-open-cover-games.md) for
both response sizes and for selection from a sequence. The
[single-choice strategy theorem](strategic-single-targets.md)
now gives the desired strategy whenever the two conditions hold.

*Necessity.* A strategy for single choices gives finite choices and
also gives selections for any prescribed sequence. $\blacksquare$
