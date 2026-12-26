---
name: 'Compact sets meeting the base of a private co-countable extension'
kind: general
concerns:
  properties: [pointwise-countable-type, has-compact-set-of-countable-character]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.no_witness_at_base
---
## Statement

Let $N$ be nonempty. No compact subset of the
[private co-countable extension](../operators/private-cocountable-extension.md) $P(X,N)$
meeting $X$ has [countable character](../properties/pointwise-countable-type.md).

## Proof

Suppose that $K$ is compact, $x\in K\cap X$ and $(V_n)$ is a countable open neighbourhood
base of $K$. Each $V_n$ contains all but countably many of the copies belonging to $x$.
Their intersection therefore contains uncountably many of these copies. A
[compact set meets only finitely many copies](../operators/private-cocountable-extension.md),
so choose one of the copies in the intersection that misses $K$. Its open complement is
a neighbourhood of $K$ containing none of the $V_n$. $\blacksquare$
