---
name: 'Weakly Lindelöf $\alpha_4$ groups of pointwise countable type have weight at most the continuum'
kind: implication
hypotheses: [admits-topological-group-structure, weakly-lindelof, alpha-4, pointwise-countable-type]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.Alpha.CompactGroup.weight_of_local
lean_proof: "@TopologyByExample.Alpha.CompactGroup.weight_of_local X t h1 h2 h3 h4"
---
## Statement

Every [weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
satisfying [$\alpha_4$](../properties/alpha-4.md) has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

Apply the [weight bound](group-weakly-lindelof-subspace-weight.md) to
the identity map. Together with the
[character criterion](group-alpha-character.md) and the
[bounds on the bounding number](bounding-number-bounds.md) this gives
$w(G)\le\chi(G)<\mathfrak b\le\mathfrak c$. $\blacksquare$
