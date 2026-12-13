---
value: true
status: lean
lean: TopologyByExample.CozeroMore.longLine
---
Let $U$ be cozero. Two closed sets unbounded above must intersect.
Indeed, choose an increasing sequence alternating between them.
It has a supremum since countable subsets are bounded above, and
both subsequences converge to that supremum. Thus if the complement
of $U$ is unbounded above, every closed subset of the space contained
in $U$ is bounded above. As $U$ is a countable union of such sets,
it too is bounded above.

Consequently $U$ contains a final interval or misses one. In the latter
case use normality to choose a cozero set disjoint from $U$ containing
a final interval, separating two disjoint closed rays. Repeat at the
other end with the order reversed. The union of $U$ and the cozero
sets chosen so far covers the complement of a bounded interval.

Choose a countable dense set in that interval. For each chosen point
outside $\overline U$, add a cozero neighbourhood disjoint from $U$,
using complete regularity. All the cozero sets chosen apart from $U$
have cozero union, disjoint from $U$, and together with $U$ they form
a dense set. $\blacksquare$
