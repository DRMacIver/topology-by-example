---
name: A common surface chart compatible with two prescribed coordinate germs
kind: general
concerns: {properties: [locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.two_germs
---
## Statement

Call a homeomorphism of an open set in a space $X$ onto an open
set in $\mathbb C$ a chart. Suppose distinct points $x,y$ belong
to the domain $U$ of a common chart. Let $e$ be a chart at $x$
and $f$ a chart at $y$.

There is a chart $g$ with domain $U$ such that $ge^{-1}$ near
$e(x)$ and $gf^{-1}$ near $f(y)$ are of class $C^2$, with
invertible real derivatives at the indicated points.

## Proof

Write $d$ for the given chart on $U$. Use the
[plane extension](plane-germ-extension-regular.md) to find a
homeomorphism $H$ of the plane agreeing with $ed^{-1}$ near
$d(x)$. Then $d'=Hd$ agrees with $e$ near $x$.

Apply the extension again, now to $f(d')^{-1}$ at $d'(y)$,
requiring regularity at $d'(x)$. Write $L$ for the resulting
plane homeomorphism. The chart $g=Ld'$ agrees with $f$ near $y$,
and $ge^{-1}$ agrees with $L$ near $e(x)$. $\blacksquare$
