---
name: 'Groups of pointwise countable type with $\alpha_4$ exclude $\beta\mathbb N$'
kind: implication
hypotheses: [admits-topological-group-structure, alpha-4, pointwise-countable-type]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.Alpha.CompactGroup.no_beta
lean_proof: "@TopologyByExample.Alpha.CompactGroup.no_beta X t h1 h2 h3"
---
## Statement

No [topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
satisfying [$\alpha_4$](../properties/alpha-4.md)
[contains a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The [character criterion](group-alpha-character.md) gives
$\chi(G)<\mathfrak b\le\mathfrak c$ by the
[bounds on $\mathfrak b$](bounding-number-bounds.md). A copy of
$\beta\mathbb N$ would be compact, hence weakly Lindelöf. Its weight would
be [at most $\chi(G)$](group-weakly-lindelof-subspace-weight.md), whereas
even the remainder [has weight at least $\mathfrak c$](power-copy-beta-nat.md). $\blacksquare$
