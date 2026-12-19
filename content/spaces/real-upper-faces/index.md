---
name: The nonempty finite subsets of the reals with the upper set topology
construction: base
lean:
  type: TopologyByExample.UpperSetFinsetReal.Space
  module: TopologyByExample.Spaces.RealUpperFaces
forms:
  subject: the space of nonempty finite subsets of the reals with the upper set topology
---
## Definition

Let $X$ consist of all nonempty finite subsets of $\mathbb R$.
A subset $U$ of $X$ is open if $S\in U$ and $S\subseteq T\in X$
imply $T\in U$. Thus the smallest neighbourhood of $S$ is
$$
\uparrow S=\{T\in X:S\subseteq T\}.
$$

## Description

This [Alexandrov](alexandrov.md) space is [contractible](contractible.md).
The [closed discrete set of singleton points](closed-discrete-continuum.md)
has the cardinality of the continuum. Its members have smallest
neighbourhoods forming a point-finite cover, which gives
[metacompactness](metacompact.md). This same cover has
[no countable subcover](lindelof.md), although the space satisfies
the [countable chain condition](countable-chain-condition.md).
