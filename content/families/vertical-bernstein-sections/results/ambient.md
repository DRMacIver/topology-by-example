---
name: 'The original Bernstein set'
order: 22
status: lean
lean: TopologyByExample.VerticalBernstein.Complete.cdh
when: [controlled]
---
## Statement

If $X$ has a controlling group, then $X$ is connected and countable
dense homogeneous.

## Proof

As a Bernstein subset of $V$ it is
[connected](../../bernstein-colors/values/connected.md) and
[dense](../../bernstein-colors/results/density.md).
Take $X=P$ in a [complete triple](construction.md).
A countable dense subset of $X$ is dense in $V$ and disjoint
from $Q$. Hence two such sets are carried to each other by
a member of $G$. Its restriction is a homeomorphism of $X$. $\blacksquare$
