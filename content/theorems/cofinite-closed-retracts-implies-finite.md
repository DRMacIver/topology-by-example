---
name: An infinite cofinite space has a nonclosed retract
kind: implication
hypotheses: [has-cofinite-topology, closed-retracts]
conclusion: finite
status: lean
lean: TopologyByExample.HasCofiniteTopology.finite_of_closedRetracts
---
## Statement

If a space with the [cofinite topology](../properties/has-cofinite-topology.md)
has [closed retracts](../properties/closed-retracts.md), it is
[finite](../properties/finite.md).

## Proof

In an infinite cofinite space $X$, fix distinct points $a,b$. Send $a$ to
$b$ and leave all other points fixed. This map is continuous because
preimages of finite sets are finite. It retracts $X$ onto
$X\setminus\{a\}$, an infinite proper subset and hence not closed.
$\blacksquare$
