---
name: Ordered pairs in regular analytic countable dense homogeneous spaces
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, regular, polish]
status: lean
lean: TopologyByExample.HomogeneousCut.pairs_iff
---
## Statement

Suppose $X$ is regular, [countable dense homogeneous](../properties/countable-dense-homogeneous.md)
and a continuous image of a Polish space. For $a\ne b$ and $c\ne d$
there is a homeomorphism of $X$ taking $(a,b)$ to $(c,d)$ if and only
if all three conditions hold.

1. Some homeomorphism takes $a$ to $c$.
2. Some homeomorphism takes $b$ to $d$.
3. The points $a,b$ belong to one component exactly when $c,d$ do.

## Proof

Necessity follows from [preservation of components](homeomorphisms-preserve-components.md).
For sufficiency take homeomorphisms $e,f$ giving the first two
conditions. Then $fe^{-1}$ sends $e(b)$ to $d$. Both $e(b)$ and
$d$ differ from $c$ and agree on membership in its component by the
third condition. The [point stabiliser criterion](analytic-cdh-point-stabiliser.md)
gives a homeomorphism fixing $c$ and taking $e(b)$ to $d$.
Compose it with $e$. $\blacksquare$
