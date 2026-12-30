---
name: If CH fails, locally countable separable completely normal spaces have fewer than continuum many points
kind: implication
hypotheses: [locally-countable, separable, completely-normal]
conclusion: cardinality-less-than-c
axioms: [~ch]
status: lean
lean: TopologyByExample.Independence.strict_size_bound
---
## Statement

If the [continuum hypothesis](../axioms/ch.md) fails, every
[locally countable](../properties/locally-countable.md)
[separable](../properties/separable.md)
[completely normal](../properties/completely-normal.md) space has
[cardinality less than continuum](../properties/cardinality-less-than-c.md).

## Proof

Either $|X|\leq\aleph_1<\mathfrak c$ or the
[bound for larger spaces](locally-countable-jones-bound.md) gives
$|X|<2^{|X|}\leq\mathfrak c$. $\blacksquare$
