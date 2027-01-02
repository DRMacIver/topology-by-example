---
name: 'Modelling each $\alpha$-property of products by $\alpha_4$ on countable factors'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, indiscrete, strongly-frechet-urysohn, frechet-urysohn, sequential, countable-strong-fan-tightness, almost-discrete, countable, t2]
  operators: [product, countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Arity.simulate
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Fix a property $P$ among [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md).

Let $V$ be nonempty with $|V|\le\mathfrak c$. Suppose $(X_v)_{v\in V}$
is a family of nonempty spaces with $P$, none
[indiscrete](../properties/indiscrete.md). There are countable
[Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
spaces $(Y_v)_{v\in V}$, each failing $\alpha_3$, with the following
properties for every map $f:J\to V$. Write
$X_f=\prod_{j\in J}X_{f(j)}$ and $Y_f=\prod_{j\in J}Y_{f(j)}$.

* $Y_f$ has $\alpha_4$ if and only if $X_f$ has $P$.
* $Y_f$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md)
  if and only if $J$ is countable.
* Each of [sequentiality](../properties/sequential.md), the
  [Fréchet–Urysohn property](../properties/frechet-urysohn.md)
  and the strong Fréchet–Urysohn property holds in $Y_f$ if and
  only if $J$ is countable and $X_f$ has $P$.

## Proof

The condition that $X_f$ has $P$ satisfies the
[three rules on multiplicities and size](alpha-product-patterns-necessary.md).
The [classification of $\alpha_4$ in mixed products](alpha-4-product-patterns.md)
applied to this condition gives the spaces $Y_v$ with all three
properties. $\blacksquare$
