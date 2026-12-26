---
name: 'A nodec countable power requires an indiscrete topology'
kind: transfer
operator: countable-power
clauses:
  - [~result.nodec, arg1.indiscrete]
status: lean
lean: TopologyByExample.NodecSpace.indiscrete_of_countablePower
---
## Statement

If the [countable power](../operators/countable-power.md) $X^{\mathbb N}$
is [nodec](../properties/nodec.md), then $X$ is
[indiscrete](../properties/indiscrete.md).

## Proof

Suppose some open set $U$ contains $b$ and misses $a$. Let $D$ consist
of the sequences taking the value $b$ at exactly one coordinate and the
value $a$ elsewhere. The constant sequence with value $a$ is in the
closure of $D$, but not in $D$.

Every sequence eventually constant with value $b$ has a neighbourhood
disjoint from $D$, obtained by requiring membership in $U$ at two of
the later coordinates. Such sequences are dense, so $\overline D$ has
empty interior. Thus $D$ is nowhere dense and not closed. $\blacksquare$
