---
name: 'Common fixed points for commuting nonexpansive maps of plane continua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.common_fixed_nonexpansive
references:
  - {source: demarr-1963, locator: "Theorem, p. 1139", note: "the case of compact convex subsets of Banach spaces"}
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Any family
$(f_i)_{i\in I}$ of commuting self-maps of $K$ with
$$
|f_i(x)-f_i(y)|\le |x-y| \qquad (i\in I,\ x,y\in K)
$$
has a common fixed point. The family may be infinite.

## Proof

A nonexpansive map preserves every strict distance threshold, so
it [has a fixed point](planar-fixed-by-scales.md). A composition
of two nonexpansive maps is nonexpansive as well. Thus all the
hypotheses of the
[two-fold composition test](planar-commuting-pair-test.md) hold.
$\blacksquare$
