---
name: "Monotone models in the one-dimensional compact test"
kind: general
concerns:
  properties: [dim-at-most-one, compact, metrizable, locally-connected, finitely-generated-fundamental-group]
status: lean
lean: TopologyByExample.CurveTests.Factors.monotone
---
## Statement

Suppose $X$ passes the [one-dimensional compact test](compact-curve-test-homotopy.md).
For every continuous $f:A\to X$ on a compact metrizable locally
connected space one can choose $f\simeq qp$ with
$p:A\to Y$ a continuous surjection with connected fibres, $q:Y\to X$
continuous and $Y$ compact metrizable locally connected of dimension
at most one. If all [fundamental groups of $A$ are finitely generated](../properties/finitely-generated-fundamental-group.md),
each point of $Y$ has a neighbourhood containing no simple closed curve.

## Proof

Take $f\simeq ig$ with $g:A\to B$, where $B$ is Hausdorff of
dimension at most one. Give $g$ its
[monotone–light factorisation](monotone-light-factorisation.md)
$g=rp$. The compact Hausdorff quotient $Y$ is locally connected,
since the preimage of a component of an open set is a union of
components of its open preimage. The complements of images of
complements of finite unions of basic open sets give a countable base,
by compactness of the fibres. Thus $Y$ is metrizable. The
[dimension bound for light maps](light-map-dimension-bound.md)
applied to $r$ gives $\dim Y\le 1$. Take $q=ir$.

The domain $A$ is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
For finitely generated fundamental groups the
[small circle theorem](monotone-small-circles.md) applies to $p$. $\blacksquare$
