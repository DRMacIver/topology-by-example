---
name: Countable dense open sets have finite complement under limit point compactness and CDH
kind: general
concerns: {properties: [countable-dense-homogeneous, limit-point-compact, separable]}
status: lean
lean: TopologyByExample.ThinCDH.finite_complement
---
## Statement

In a [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
[limit point compact](../properties/limit-point-compact.md) space
every countable dense open set has finite complement.

## Proof

Let $U$ be such a set. If its complement were infinite, take a
limit point $x$ of the complement. A homeomorphism carries $U$ to
the countable dense set $U\cup\{x\}$. The latter is therefore an
open neighbourhood of $x$ missing every point of the complement
other than possibly $x$ itself, a contradiction. $\blacksquare$
