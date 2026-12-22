---
property: trivial-first-homology
value: false
when: [nontrivial]
status: lean
lean: TopologyByExample.LineWithOrigins.not_trivialFirstHomology
---
Label one origin by $+1$ and all the others by $-1$. Take two copies of
the punctured line, indexed by $s\in\{+1,-1\}$. For each origin labelled
$u$, join the negative ray of copy $s$ to the positive ray of copy $su$
through a new point above that origin. Give each such line its usual
topology as an open subspace. The two lines above any one chart map
homeomorphically onto that chart, giving a double cover.

A loop going from $-1$ to $1$ through one origin and returning through
an oppositely labelled origin interchanges the sheets. The monodromy
therefore maps the fundamental group onto the group of order two. Since
this group is abelian, the map factors through the abelianization,
which is the first integral homology group. $\blacksquare$
