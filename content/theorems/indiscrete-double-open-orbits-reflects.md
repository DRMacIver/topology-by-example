---
name: "Indiscrete double reflects open orbits"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.open-orbits, arg1.open-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.openOrbits_of_finite_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.openOrbits_of_finite_prod (I := TopologyByExample.IndiscreteBool)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [open homeomorphism orbits](../properties/open-orbits.md), then so does $X$.

## Proof

Put $Y=X\times I_2$, let $p$ be the projection and let $h$ be a homeomorphism of $Y$. It induces a homeomorphism $e$ of the Kolmogorov quotient of $Y$, which is also that of $X$. The class of a point of the quotient in $Y$ has twice the size of its class in $X$, and $h$ preserves the sizes of classes in $Y$. Since $2\kappa=2\lambda$ implies $\kappa=\lambda$ for cardinals, $e$ preserves the sizes of classes in $X$, so it [lifts](kolmogorov-quotient-lifts.md) to a homeomorphism $g$ of $X$. Thus $g(p(a))$ and $p(h(a))$ are indistinguishable for every $a\in Y$. Composing $g$ with a transposition of two indistinguishable points, which is a homeomorphism, we may also arrange $g(p(a))=p(h(a))$ at any one chosen point $a$.

Take $z$ in the orbit of $x$ and a point $a$ with $p(a)=z$. The orbit of $a$ is open, and its image under the open map $p$ is an open neighbourhood of $z$. Choosing $g$ correctly at $a$ shows that this image lies in the orbit of $z$, which is that of $x$. $\blacksquare$
