---
name: '$\alpha_4$ implies $\alpha_2$ in pointwise function spaces with ultrametrizable target'
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg2.ultrametrizable, ~result.alpha-4, result.alpha-2]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.two_of_ultra_target
---
## Statement

Let $Y$ be [ultrametrizable](../properties/ultrametrizable.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then it has
[$\alpha_2$](../properties/alpha-2.md).

## Proof

The conclusion is immediate if $Y$ has at most one point. Otherwise
take distinct $a,b\in Y$ and a compatible ultrametric. Finite powers
with the maximum metric are again ultrametric. For the
[two-value test](pointwise-alpha-tests.md) with $Z=Y$ use the map
taking $a$ where $d(F(x),G(x))<2r$, and $b$ elsewhere.

The first region is open by continuity. Its complement is open as
well. Indeed if the distance is at least $2r$ at $x$, then on a
neighbourhood of $x$ both $F$ and $G$ move by less than $2r$.
The ultrametric inequality keeps their distance at least $2r$
throughout this neighbourhood. Thus the test is continuous.
$\blacksquare$
