---
name: Euler characteristic zero after multiplication by a cofinite-point extension
kind: general
concerns:
  properties: [euler-characteristic-zero, contractible, open-path-components]
status: lean
lean: TopologyByExample.EulerComponents.product_zero
---
## Statement

Suppose $X$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md)
and $Y$ is [contractible](../properties/contractible.md). If the added
point $p$ of the [cofinite-point extension](../operators/cofinite-point.md)
$E(Y)$ forms a singleton path component, then $X\times E(Y)$ has Euler
characteristic zero.

## Proof

The two natural inclusions give a continuous bijection
$$
(X\times Y)\sqcup X\longrightarrow X\times E(Y),
$$
where the second copy of $X$ maps to $X\times\{p\}$. Every singular
simplex projects into a single path component of $E(Y)$. It therefore
lifts continuously to one summand, since each summand embeds. Hence the
bijection [preserves singular homology](simplexwise-inverse-homology-isomorphism.md).

The [contractible factor](product-euler-characteristic-zero-contractible-factor.md)
gives $X\times Y$ Euler characteristic zero. So the
[disjoint sum](sum-euler-characteristic-zero.md) also has Euler
characteristic zero, as does $X\times E(Y)$. $\blacksquare$
