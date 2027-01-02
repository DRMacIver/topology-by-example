---
name: Finite indistinguishability classes can prevent the full transversal dichotomy from lifting
kind: general
concerns:
  properties: [compact, t2, alpha-2, alpha-1-5, full-transversal-dichotomy]
  operators: [kolmogorov-quotient]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.exists_finite_quotient_not_full
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a compact [$\alpha_2$](../properties/alpha-2.md) space $X$
that fails the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
and whose [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
is Hausdorff, has [$\alpha_{1.5}$](../properties/alpha-1-5.md)
and satisfies the full transversal dichotomy. All indistinguishability
classes are finite, only countably many have more than one point,
and their sizes are unbounded.

## Proof

*The compact space.* Under $\mathfrak p=\mathfrak c$ there is a
[compactified Ψ-space with Cantor labels](labelled-psi-compactification.md)
that [has $\alpha_{1.5}$ and fails $\alpha_1$](alpha-1-5-labelled-psi.md).
Call this compact Hausdorff space $Y$. In particular
$Y$ [has $\alpha_2$](alpha-1-5-implies-alpha-2.md).

Apply the [finite-copy construction](transversal-finite-copies.md)
to $Y$. It gives a surjection $f:X\to Y$ inducing the topology of
$X$, with $X$ failing the full dichotomy. Every fibre is finite
and only countably many have more than one point. An open cover of
$X$ consists of preimages of open sets in $Y$. Since $f$ is onto,
these open sets cover $Y$, and a finite subcover pulls back to a
finite subcover of $X$.

*The quotient.* Two points of $X$ are indistinguishable exactly
when they have the same image. Indeed, open sets of $X$ are unions
of fibres and distinct images have disjoint neighbourhoods. In
particular the classes are finite and only countably many are
nonsingletons.

Send each class to the image of a representative. This embeds the
quotient in $Y$ since its open sets correspond exactly to preimages
of open sets of $Y$. Thus the quotient is Hausdorff and
[inherits $\alpha_{1.5}$](alpha-properties-hereditary.md), which
[implies the full dichotomy](alpha-1-5-implies-full-transversal-dichotomy.md).
Its $\alpha_2$ property [lifts to $X$](kolmogorov-quotient-alpha-2.md).

If the class sizes had a common finite bound, the full dichotomy
would also [lift to $X$](transversal-full-exceptions.md).
This contradicts the choice of $X$. $\blacksquare$
