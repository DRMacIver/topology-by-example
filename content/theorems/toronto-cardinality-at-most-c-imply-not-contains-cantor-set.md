---
name: A Toronto space containing a Cantor set has size above the continuum
kind: implication
hypotheses: [toronto, cardinality-at-most-c]
conclusion: ~contains-cantor-set
status: lean
lean: TopologyByExample.TorontoBeta.no_cantor_small
---
## Statement

No [Toronto space](../properties/toronto.md) of
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

If $X$ were such a space with a Cantor copy, it would be infinite and
[not scattered](contains-cantor-set-not-scattered.md). Hence it
[has no isolated point](infinite-toronto-isolated-implies-scattered.md).

Take a nonempty proper clopen half $K$ of the copy, obtained by fixing
one binary coordinate. Its closure in $X$ misses the other half.
This [proper closed set](toronto-small-closed.md) has size less than
$|X|$, but it contains $K$, which has size $\mathfrak c$. $\blacksquare$
