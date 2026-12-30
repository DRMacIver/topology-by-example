---
name: Clopen partitions from common closure points
kind: general
concerns: {properties: [zero-dimensional, second-countable, ultranormal, countably-paracompact]}
status: lean
lean: TopologyByExample.UltrafilterRows.CommonClosure.partition
---
## Statement

Let $e:X\to Y$ be a continuous injection between
[zero-dimensional](../properties/zero-dimensional.md) spaces, where $Y$ is
[second countable](../properties/second-countable.md). Suppose $e$ satisfies
the [common closure condition](common-closure-countable-intersections.md).
Every countable open cover of $X$ has a countable pairwise disjoint
clopen refinement covering $X$.

## Proof

Write the cover as $(U_n)_n$ and put
$W_n=Y\setminus\overline{e[X\setminus U_n]}$.
Then $e^{-1}[W_n]\subseteq U_n$ and all but countably many points of
$X$ lie in these preimages, by the
[empty intersection criterion](common-closure-countable-intersections.md).

Cover $\bigcup_n W_n$ by clopens of $Y$ each inside some $W_n$.
Second countability gives a countable subcover. Pull it back and
choose one clopen inside a suitable $U_n$ around each remaining
point of $X$. Enumerate the resulting countable clopen cover and
subtract the finitely many earlier members from each member. The
pieces remain clopen and now form the required refinement. $\blacksquare$
