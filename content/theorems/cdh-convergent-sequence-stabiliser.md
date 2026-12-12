---
name: Fixing a convergent sequence in a disconnected second-countable CDH space without isolated points
kind: general
concerns:
  properties: [second-countable, countable-dense-homogeneous, connected, has-isolated-point]
status: lean
lean: TopologyByExample.HomeoGroups.mk_pointwiseStabilizer_convergent_of_disconnected
---
## Statement

Let $X$ be a [disconnected](../properties/connected.md) [second-countable](../properties/second-countable.md) [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space with no [isolated points](../properties/has-isolated-point.md). If $x_n\to p$ in $X$, exactly $2^{\aleph_0}$ homeomorphisms of $X$ fix $p$ and every $x_n$.

## Proof

Split $X$ into two nonempty clopen sets and let $C$ be the one missing $p$. Only finitely many terms of the sequence lie in $C$. Choose any $x\in C$. By the [clopen germ theorem](cdh-clopen-germs.md), continuum many different germs at $x$ can be realised while fixing both the exceptional terms and the whole complement of $C$ pointwise. This gives the lower bound, and the [whole group has size continuum](cdh-second-countable-finite-stabiliser.md). $\blacksquare$
