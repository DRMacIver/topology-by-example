---
name: Injectively path connected spaces smaller than continuum have at most one point
kind: implication
hypotheses: [injectively-path-connected, cardinality-less-than-c]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
---
## Statement

An [injectively path connected](../properties/injectively-path-connected.md) space of
[cardinality less than continuum](../properties/cardinality-less-than-c.md)
has [at most one point](../properties/subsingleton.md).

## Proof

An injective path between distinct points would give an injection of $[0,1]$ into the
space. Since $[0,1]$ has cardinality $\mathfrak c$, this contradicts the assumed
cardinality bound. $\blacksquare$
