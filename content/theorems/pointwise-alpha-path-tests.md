---
name: 'A path in the target makes $\alpha_4$ give $\alpha_2$ in pointwise function spaces'
kind: general
concerns:
  properties: [t1, totally-path-disconnected, alpha-4, alpha-2, pseudometrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.two_of_path
---
## Statement

Suppose $Y$ is [$T_1$](../properties/t1.md) and contains a path with
distinct endpoints, so it fails to be
[totally path disconnected](../properties/totally-path-disconnected.md).
If the [pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then $C_p(X,Z)$
has [$\alpha_2$](../properties/alpha-2.md) for every
[pseudometrizable](../properties/pseudometrizable.md) space $Z$.

## Proof

Let the path $q$ run from $a$ to $b$. The open set $Y\setminus\{b\}$
contains $a$. For the [two-value test](pointwise-alpha-tests.md), use
$$
p(x)=q\left(\min\left(1,\max\left(0,
  \frac{d(F(x),G(x))-r}{r}\right)\right)\right).
$$
This map is continuous and has the required values. $\blacksquare$
