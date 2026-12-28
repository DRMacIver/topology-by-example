---
value: true
status: lean
lean: TopologyByExample.ExclusionFamilies.almostHereditarilyLindelof
---
Say that $W\subseteq\mathbb R$ fits a point $x$ if it contains all
the numbers required by $x$ and none of the numbers excluded by $x$.
These two finite sets are disjoint. Thus every point is fitted by some
finite union of intervals with rational endpoints. There are countably
many such unions.

Given a family of open sets, for each such union $W$ choose a member
$V_W$ containing a point $y_W$ fitted by $W$, whenever possible.
If $x$ belongs to any of the original open sets, take $W$ fitting $x$.
Then $V_W$ was chosen, and $x\cup y_W$ is compatible since both points
are fitted by $W$. This extension belongs to $V_W$ and to every
neighbourhood of $x$. Thus $x\in\overline{V_W}$. $\blacksquare$
