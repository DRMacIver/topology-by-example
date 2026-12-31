---
name: Quasi-regular spaces with half-line charts have uncountably many homeomorphisms
kind: implication
hypotheses: [locally-half-line, quasi-regular]
conclusion: ~countable-homeomorphism-group
conditions: [nonempty]
status: lean
lean: TopologyByExample.HalfLineBridges.Bends.uncountable
---
## Statement

A nonempty [quasi-regular](../properties/quasi-regular.md) space $X$
[locally a Euclidean half-line](../properties/locally-half-line.md)
has [uncountably many homeomorphisms](../properties/countable-homeomorphism-group.md).

## Proof

Take $f$ and $a<b$ from the theorem on
[homeomorphisms supported in an interval](half-line-quasi-regular-small-support.md),
and fix $c\in(a,b)$. For each $d\in(a,b)$ let $e_d$ be the increasing
bijection of $\mathbb R$ that is the identity outside $(a,b)$, takes $c$ to
$d$ and is linear on $[a,c]$ and on $[c,b]$. The corresponding homeomorphism
of $X$ takes $f(c)$ to $f(d)$. The uncountably many choices of $d$ give
distinct homeomorphisms. $\blacksquare$
