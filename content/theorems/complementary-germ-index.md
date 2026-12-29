---
name: The complementary germ at a point fixed throughout an isotopy
kind: general
concerns: {properties: [compact, cw-complex, fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Germ.displacement_charge
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric
[CW-complex](../properties/cw-complex.md) and $J_t$, $0\le t\le1$,
an isotopy from the identity fixing a point $p$ throughout.
Suppose that in a chart given by an open embedding
$e:\mathbb R^n\to X$ centred at $p$ the
last homeomorphism satisfies
$$
 J_1(e(y))=e(Ay)
$$
near zero, for some linear map $A$.

For each [finitely additive distribution of the Lefschetz number](lefschetz-finite-additivity.md)
$I$ there is a continuous map $g:X\to X$ satisfying
$$
 g(e(y))=e(y-Ay)\quad\text{near zero},\qquad I(\{p\},g)=1.
$$

## Proof

Since $J_t(p)=p$ and
the time interval is compact, a small closed coordinate ball stays
in the chart for all times. Make it small enough that the formula
for $J_1$ holds throughout this ball. Rescale to unit radius and
write $v_t=e^{-1}J_t e$ on this ball. The rescaling leaves $A$
unchanged.

Let $\lambda$ be a continuous function of the radius with values
in $[0,1]$, equal to one through radius $1/2$ and zero at radius
one. Define
$$
 g(e(y))=e\big(y-v_{\lambda(\|y\|)}(y)\big)
 \qquad (\|y\|\le1)
$$
and put $g=p$ elsewhere. The formulas agree on the boundary
because $v_0$ is the identity, and the complementary formula holds
on the inner half ball. At a fixed point in the ball we must have
$v_{\lambda(\|y\|)}(y)=0$. Each $v_t$ is injective and fixes zero,
so $p$ is the only fixed point.

Shrinking the output coordinates to zero gives a homotopy to the
constant map at $p$. Thus $g$ has Lefschetz number one. Since the
complement of $\{p\}$ contains no fixed point, all of this number
is contributed by $p$. $\blacksquare$
