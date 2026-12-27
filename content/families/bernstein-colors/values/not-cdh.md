---
property: countable-dense-homogeneous
value: false
when: [splits]
status: lean
lean: TopologyByExample.BernsteinGroup.not_cdh
lean_proof: 'TopologyByExample.BernsteinGroup.not_cdh A.property h_splits'
---
Choose a countable dense subset $D$ of $X$. Take a
[second dense set](../results/separated-dense.md) $E\subseteq X$
whose nonzero differences avoid all rational multiples of differences
from $D$. If a self-homeomorphism $h$ carried $D$ onto $E$, its graph
closure would be [eligible](../results/separated-graph.md), so it would
contain a pair $(x,y)$ with $x\in X$ and $y\notin X$. This is impossible,
since by continuity every point of the graph closure over $x$ has
second coordinate $h(x)$. $\blacksquare$
