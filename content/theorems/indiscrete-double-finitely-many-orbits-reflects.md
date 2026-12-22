---
name: "Indiscrete double reflects finitely many orbits"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.finitely-many-orbits, arg1.finitely-many-orbits]
status: lean
lean: TopologyByExample.IndiscreteHomeo.finitelyManyOrbits_of_finite_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.finitelyManyOrbits_of_finite_prod (I := TopologyByExample.IndiscreteBool)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ has [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md), then so does $X$.

## Proof

Put $Y=X\times I_2$, let $p$ be the projection and let $h$ be a homeomorphism of $Y$. It induces a homeomorphism $e$ of the Kolmogorov quotient of $Y$, which is also that of $X$. The class of a point of the quotient in $Y$ has twice the size of its class in $X$, and $h$ preserves the sizes of classes in $Y$. Since $2\kappa=2\lambda$ implies $\kappa=\lambda$ for cardinals, $e$ preserves the sizes of classes in $X$, so it [lifts](kolmogorov-quotient-lifts.md) to a homeomorphism $g$ of $X$. Thus $g(p(a))$ and $p(h(a))$ are indistinguishable for every $a\in Y$. Composing $g$ with a transposition of two indistinguishable points, which is a homeomorphism, we may also arrange $g(p(a))=p(h(a))$ at any one chosen point $a$.

Let finitely many points $s$ meet every orbit of $Y$. Given $x\in X$, choose $a$ over $x$ and $h$ with $h(s)=a$ for one of these points $s$. Choosing $g$ with $g(p(s))=p(h(s))$ shows that the finitely many points $p(s)$ meet every orbit of $X$. $\blacksquare$
