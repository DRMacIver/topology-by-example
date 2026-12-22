---
value: false
status: lean
lean: TopologyByExample.DiagonalSequenceLine.not_normalSpace
---
Let $H$ be the set of labels $r(1,s)$, and let $F$ be the set of labels $r(n,s)$ with $n>1$. These sets are disjoint, since the labels are distinct. They are closed, because every assigned sequence has all its terms other than its limit among the ground points.

By [the argument for countable metacompactness](countably-metacompact.md), every open set that contains $F$ contains all but countably many ground points. We show the same for an open set $U$ that contains $H$. Suppose that the set $M$ of ground points outside $U$ is uncountable. Let $s$ be a sequence that enumerates a subset of $M$ that is countable and dense in $M$ in the usual topology of $\mathbb R$. The closure of the range of $s$ in the usual topology contains $M$, so it is uncountable. Hence the point $r(1,s)$ of $H$ was assigned a sequence of terms of $s$. These terms are outside $U$, although $U$ is an open neighbourhood of $r(1,s)$, a contradiction.

The set of ground points is [uncountable](countably-metacompact.md). So any open sets that contain $H$ and $F$ have a ground point in common. $\blacksquare$
