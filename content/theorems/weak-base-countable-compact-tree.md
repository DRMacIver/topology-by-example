---
name: 'Counting relatively compact sets by branching at condensation points'
kind: general
concerns:
  properties: [weakly-first-countable, hereditarily-paracompact, noetherian]
status: lean
lean: TopologyByExample.RadialMore.Weak.countable_of_splitting
---
## Statement

Suppose $X$ is [weakly first countable](../properties/weakly-first-countable.md)
and [hereditarily paracompact](../properties/hereditarily-paracompact.md).
Assume that each of the following sets is countable.

* The intersection of the open neighbourhoods of any one point.
* Any [Noetherian](../properties/noetherian.md) subspace.
* The closure of any countable subset.

If every open cover of $X$ has a finite subfamily covering $K\subseteq X$,
then $K$ is countable.

## Proof

Suppose $K$ is uncountable. Use the
[decreasing sets $B_n(x)$ detecting finiteness](weak-base-finite-intersections-compact.md)
for $K$. Construct a tree of uncountable subsets of $K$, starting with
$K$ itself. At a node labelled $A$ choose a point $p_A\in A$. For the
children take the [countable family](weak-base-condensation-splitting.md)
obtained by splitting $A\setminus\{p_A\}$ with these $B_n(x)$. The
open cover hypothesis holds for every subset of $K$.

The tree has only countably many nodes. The closure of all the chosen
points is countable, so enumerate it as $d_0,d_1,\ldots$, allowing
repetitions. Follow a branch, at step $j$ choosing a child disjoint
from some $B_n(d_j)$. Along this branch the chosen points are all
distinct because each child omits its parent's point. Yet for every
$d_j$ some $B_n(d_j)$ meets the branch's chosen points only finitely.
At points outside the closure some $B_n(x)$ misses all chosen points.
The finiteness criterion now contradicts the infinitude of the branch. $\blacksquare$
