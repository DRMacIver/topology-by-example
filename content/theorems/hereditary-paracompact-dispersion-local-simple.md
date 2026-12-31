---
name: Local simple connectivity under hereditary paracompactness and countable dispersion
kind: implication
hypotheses: [t1, hereditarily-paracompact, has-countable-dispersion-set, locally-path-connected, semilocally-simply-connected]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.MonotoneLight.localSimple_of_hereditarilyParacompact
---
## Statement

Let $X$ be a [hereditarily paracompact](../properties/hereditarily-paracompact.md)
[$T_1$](../properties/t1.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [locally path connected](../properties/locally-path-connected.md)
and [semilocally simply connected](../properties/semilocally-simply-connected.md),
then it is [locally simply connected](../properties/locally-simply-connected.md).

## Proof

Under [hereditary paracompactness and countable dispersion](hereditarily-paracompact-light-factorisation.md),
every continuous $I^2\to X$ factors through a compact Hausdorff space
$Y$ by a surjection with connected fibres followed by a map with
totally disconnected fibres. The latter map gives
[$\dim Y\le 1$](light-map-countable-dispersion-dimension.md).
Every map of the contractible square to the circle lifts to the
real line, so $Y$ [contains no circle](monotone-image-no-circle.md).
The [square factorisation criterion](square-factorisation-local-simple.md)
gives local simple connectivity. $\blacksquare$
