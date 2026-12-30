---
name: 'Point stabilizers from a half-line chart'
kind: implication
hypotheses: [locally-half-line, quasi-regular]
conclusion: nontrivial-point-stabilizers
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.stabilizers
---
## Statement

Every [quasi-regular](../properties/quasi-regular.md) space
[locally a Euclidean half-line](../properties/locally-half-line.md)
has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md).

## Proof

Given a point $x$, take a closed interval $[a,b]$ inside an open
line as in the [construction of local homeomorphisms](half-line-quasi-regular-uncountable-homeomorphism-group.md).
At least one of two disjoint nondegenerate closed subintervals misses
$x$. On that subinterval move one interior point to another and
extend by the identity elsewhere. This homeomorphism fixes $x$ and
is nontrivial. $\blacksquare$
