---
name: "Indiscrete double reflects bihomogeneity"
kind: transfer
operator: indiscrete-double
clauses:
  - [~result.bihomogeneous, arg1.bihomogeneous]
status: lean
lean: TopologyByExample.IndiscreteHomeo.bihomogeneous_of_finite_prod
lean_proof: "fun h0 ↦ let _ := h0; TopologyByExample.IndiscreteHomeo.bihomogeneous_of_finite_prod (I := TopologyByExample.IndiscreteBool)"
---
## Statement

If the [indiscrete double](../operators/indiscrete-double.md) $X\times I_2$ is [bihomogeneous](../properties/bihomogeneous.md), then so is $X$.

## Proof

Put $Y=X\times I_2$, let $p$ be the projection and let $h$ be a homeomorphism of $Y$. It induces a homeomorphism $e$ of the Kolmogorov quotient of $Y$, which is also that of $X$. The class of a point of the quotient in $Y$ has twice the size of its class in $X$, and $h$ preserves the sizes of classes in $Y$. Since $2\kappa=2\lambda$ implies $\kappa=\lambda$ for cardinals, $e$ preserves the sizes of classes in $X$, so it [lifts](kolmogorov-quotient-lifts.md) to a homeomorphism $g$ of $X$. Thus $g(p(a))$ and $p(h(a))$ are indistinguishable for every $a\in Y$. Composing $g$ with a transposition of two indistinguishable points, which is a homeomorphism, we may also arrange $g(p(a))=p(h(a))$ at any one chosen point $a$.

Given $x,y\in X$, if they are indistinguishable their transposition is a homeomorphism. Otherwise choose $h$ interchanging points over $x$ and over $y$. Then $g(x)$ is indistinguishable from $y$ and $g(y)$ from $x$. Following $g$ by the transposition of $g(x)$ and $y$ and then by that of $g(y)$ and $x$ gives a homeomorphism interchanging $x$ and $y$. $\blacksquare$
