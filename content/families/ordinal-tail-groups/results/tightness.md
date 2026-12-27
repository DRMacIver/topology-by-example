---
name: 'Tightness and the sizes of initial segments'
order: 17
status: lean
lean: TopologyByExample.OrdinalTail.tightness_profile
---
## Statement

The tightness of $G$ is $\aleph_1$ if and only if every proper
initial segment of $I$ has cardinality at most $\aleph_1$.
If $|I|=\aleph_2$ and the segment bound fails, the tightness
is $\aleph_2$.

## Proof

*From the segment bound to tightness.* The [Hausdorff](../values/t2.md)
[P-space](../values/p-space.md) $G$ has closed countable subsets
but [no isolated points](../values/isolated.md), so countable
tightness is impossible.

If $\operatorname{cf} I\le\aleph_1$, the segment bound implies
$|I|\le\aleph_1$ by covering $I$ by at most $\aleph_1$ bounded
segments, each including its last point. The [cardinality](size.md)
of $G$ suffices. Otherwise, for $x\in\overline A$ repeat the
[simultaneous approximation argument](normal.md) with $z=x$,
using $A$ and $\{x\}$ as the two sets. The chosen approximants
from $A$ converge to $x$ since the other sequence is constant
at $x$. This gives the required bound on tightness.

*From tightness to the segment bound.* If the bound fails, let
$b$ be the first point with more than $\aleph_1$ predecessors.
No set of at most $\aleph_1$ predecessors is cofinal below $b$,
since the earlier segments ending at such points would cover
all predecessors and each has size at most $\aleph_1$. Thus
$t_b$ lies in the closure of the earlier tails, by choosing
a starting point below $b$ above all tested predecessors.
Any $\aleph_1$ or fewer earlier tails have bounded starts below
$b$, so testing a common upper bound separates them from $t_b$.
This gives tightness greater than $\aleph_1$, and if
$|I|=\aleph_2$ the cardinality of $G$ gives equality with
$\aleph_2$. $\blacksquare$
