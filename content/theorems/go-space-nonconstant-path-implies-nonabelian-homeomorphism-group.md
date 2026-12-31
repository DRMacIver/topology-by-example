---
name: 'Noncommuting homeomorphisms from a path in a generalized ordered space'
kind: implication
hypotheses: [go-space, ~totally-path-disconnected]
conclusion: ~abelian-homeomorphism-group
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.not_abelianHomeomorphismGroup
---
## Statement

If a [generalized ordered space](../properties/go-space.md) contains
[a path between distinct points](../properties/totally-path-disconnected.md),
its [homeomorphism group](../properties/abelian-homeomorphism-group.md)
is nonabelian.

## Proof

Work in the [open copy of the real line](go-space-nonconstant-path-implies-uncountable-homeomorphism-group.md)
supplied by the path. On each of $[-1,1]$ and $[0,2]$ move the
midpoint half a unit to the right, fix the endpoints and interpolate
linearly on either side of the midpoint. Extend both maps by the
identity to obtain homeomorphisms $f$ and $g$, respectively. Now
$g(f(0))=g(1/2)=3/4$, whereas $f(g(0))=f(0)=1/2$.
$\blacksquare$
