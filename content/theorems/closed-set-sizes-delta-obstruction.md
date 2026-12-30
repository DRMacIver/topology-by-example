---
name: Uncountable spaces whose closed sets are countable or cocountable are not Δ-spaces
kind: general
concerns: {properties: [delta-set-space, countable]}
status: lean
lean: TopologyByExample.Independence.ClosedSizes.not_delta
---
## Statement

If $X$ is uncountable and every closed set is countable or has
countable complement, then $X$ is not a
[$\Delta$-space](../properties/delta-set-space.md).

## Proof

Split $X$ into countably many disjoint uncountable pieces, using
$|X|=\aleph_0\cdot |X|$. The unions of successive tails are decreasing
with empty intersection. Every open superset of any such union is
uncountable and hence has countable complement. Countably many such
open sets have nonempty intersection. $\blacksquare$
