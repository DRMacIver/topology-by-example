---
name: The sets $(-\delta, \delta) \setminus A$ are regular open
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.interior_closure_Ioo_diff
order: 2
---
## Statement

For every $\delta > 0$ the set $V = (-\delta, \delta) \setminus A$ is regular open: it is the
interior of its closure.

## Proof

The set $V$ is open, so $V \subseteq \operatorname{int} \overline{V}$. Conversely let
$W = \operatorname{int} \overline{V}$, an open set; we show $W \subseteq V$. By the result that
[away from $0$ the topology agrees with the Euclidean topology](euclidean-away-from-zero.md),
a neighbourhood of a point $y \ne 0$ is a Euclidean neighbourhood of $y$.

*$W \subseteq (-\delta, \delta)$.* The closed interval $[-\delta, \delta]$ is Euclidean closed,
hence closed, and contains $V$, so $W \subseteq \overline{V} \subseteq [-\delta, \delta]$. If
$\delta \in W$, then $W$ is a neighbourhood of $\delta \ne 0$, hence a Euclidean one, and it would
contain points greater than $\delta$. So $\delta \notin W$, and likewise $-\delta \notin W$.

*$W$ misses $A$.* Suppose $y \in W \cap A$, say $y \in [\frac{1}{2n+1}, \frac{1}{2n}]$. Then
$y \ne 0$, so $W$ is a Euclidean neighbourhood of $y$, and it meets the open interval
$J = (\frac{1}{2n+1}, \frac{1}{2n})$, since $y$ lies in its Euclidean closure. Let $z \in W \cap J$.
Then $z \in \overline{V}$, and $J$ is an open set containing $z$, so $J$ meets $V$. But
$J \subseteq A$ and $V \cap A = \emptyset$, a contradiction.

So $W \subseteq (-\delta, \delta) \setminus A = V$. $\blacksquare$
