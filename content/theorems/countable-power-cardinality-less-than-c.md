---
name: A countable power has cardinality below the continuum iff the space has at most one point
kind: transfer
operator: countable-power
clauses:
  - [~result.cardinality-less-than-c, arg1.subsingleton]
  - [result.cardinality-less-than-c, ~arg1.subsingleton]
status: lean
lean: TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff
lean_proof: '⟨TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff.1, TopologyByExample.cardinalityLessThanContinuum_pi_nat_iff.2⟩'
---
## Statement

The countable power $X^{\mathbb{N}}$ has [cardinality less than the continuum](../properties/cardinality-less-than-c.md) if and only if $X$ has [at most one point](../properties/subsingleton.md).

## Proof

If $X$ has at most one point, the same holds for its countable power. If $X$ has two distinct points, the sequences taking values in this pair already form a set of cardinality $2^{\aleph_0} = \mathfrak{c}$. $\blacksquare$
