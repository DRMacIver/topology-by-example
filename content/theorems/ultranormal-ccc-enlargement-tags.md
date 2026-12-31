---
name: The ultranormal ccc enlargement is not extremally disconnected
kind: general
concerns: {properties: [extremally-disconnected, ultranormal, countable-chain-condition]}
status: lean
lean: TopologyByExample.Independence.CccEnvelope.not_extremallyDisconnected
---
## Statement

The [ultranormal ccc enlargement](ultranormal-ccc-enlargement.md)
is not [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

For each $n$ let $V_n$ consist of points with first positive numerical
tag $n$. This is clopen and the $V_n$ are disjoint. Every open
neighbourhood of an original point $y$ meets $V_n$ for all sufficiently
large $n$. Indeed, choose a finite label pattern witnessing a cell
about $y$ in the neighbourhood. Each numerical bit tested in this
pattern is zero because the original points have no positive tags.
For $n$ beyond the tests, extend the pattern by requiring bit $n$ to be
one and all earlier bits to be zero. Some row realizes the new pattern
outside the exceptional set.

The union of the even levels and the union of the odd levels are
disjoint open sets whose closures both contain the original space.
If the closure of the first union were open, it would be a neighbourhood
of $y$ disjoint from the second, a contradiction. $\blacksquare$
