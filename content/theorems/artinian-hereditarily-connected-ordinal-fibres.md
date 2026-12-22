---
name: Representation of hereditarily connected Artinian spaces
kind: general
concerns: {properties: [artinian, hereditarily-connected, indiscrete]}
status: lean
lean: TopologyByExample.OrdinalFibres.exists_homeomorph
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
[Artinian](../properties/artinian.md) space is homeomorphic to an
[ordinal with nonempty indiscrete fibres](ordinal-indiscrete-fibres.md).

## Proof

Let $q\colon X\to Y$ identify points with the same open neighbourhoods.
Since every open subset of $X$ is a union of fibres of $q$, taking
inverse images identifies the open sets of $Y$ with those of $X$ and
preserves inclusion in both directions. Hence $Y$ is hereditarily
connected and [Artinian](kolmogorov-quotient-artinian.md).

The quotient $Y$ is T₀, so it is
[scattered](artinian-t0-implies-scattered.md). By the
[well-order description](hereditarily-connected-scattered-well-order.md)
it is homeomorphic to an ordinal $\alpha$ with the lower set topology.
Index the fibres of $q$ by $\alpha$ using this homeomorphism. The resulting
bijection of $X$ with their disjoint union identifies the open sets on
both sides with inverse images of lower sets of $\alpha$. $\blacksquare$
