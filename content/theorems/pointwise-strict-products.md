---
name: Simultaneous pointwise approximation with varying targets
kind: general
concerns:
  properties: [developable, t1, sequential, zero-dimensional, frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.strict_pi_of_sequential
---
## Statement

Suppose $Y$ is [$T_1$](../properties/t1.md) with at least two points and
$C_p(X,Y)$ is [sequential](../properties/sequential.md). Let $(Z_i)_{i\in I}$
be a countable family of [developable spaces](../properties/developable.md).
If $X$ is [zero-dimensional](../properties/zero-dimensional.md) or
every $Z_i$ is zero-dimensional, then
$\prod_{i\in I}C_p(X,Z_i)$ is
[strictly Fréchet–Urysohn](strict-frechet-induced.md).

## Proof

Replace $X$ by its [clopen topology](pointwise-clopen-domain.md),
which [has the $\gamma$-property](pointwise-clopen-gamma.md).
This leaves every factor unchanged. By the
[coordinate homeomorphism](pointwise-target-products.md) their product
is the pointwise function space into $\prod_i Z_i$. This target is
[developable](developable-countable-product.md), so the
[selection theorem](pointwise-developable-selection.md) applies. $\blacksquare$
