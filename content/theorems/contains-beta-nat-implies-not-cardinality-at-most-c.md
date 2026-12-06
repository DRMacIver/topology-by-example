---
name: Spaces containing a copy of $\beta\mathbb{N}$ do not have cardinality at most $\mathfrak{c}$
kind: implication
hypotheses:
- contains-beta-nat
conclusion: ~cardinality-at-most-c
status: lean
lean: TopologyByExample.CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
---
## Statement

No space of [cardinality at most $\mathfrak{c}$](../properties/cardinality-at-most-c.md) [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md).

## Proof

Since $|\beta\mathbb{N}| = 2^{\mathfrak{c}} > \mathfrak{c}$ and an embedding is injective, $|X| \ge 2^{\mathfrak{c}} > \mathfrak{c}$. $\blacksquare$
