---
name: 'Closed compact subspaces of symmetrizable spaces are hereditarily Lindelöf'
kind: general
concerns:
  properties: [symmetrizable, compact, hereditarily-lindelof]
status: lean
lean: TopologyByExample.Develop.compact_lindelof
---
## Statement

In a [symmetrizable](../properties/symmetrizable.md) space $X$, each
closed [compact](../properties/compact.md) subspace $K$ is
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md).

## Proof

Symmetric balls restricted to $K$ test relative openness. For the
forward implication restrict the test from an ambient open set.
Conversely, if $A\subseteq K$ contains a restricted ball at each
of its points, $A\cup(X\setminus K)$ contains an ambient ball at
each of its points and hence is open.

Every infinite subset of $K$ has an accumulation point in $K$, so
$K$ has countable extent. Apply the
[countable extent theorem for symmetrizable spaces](symmetrizable-countable-extent-implies-hereditarily-lindelof.md). $\blacksquare$
