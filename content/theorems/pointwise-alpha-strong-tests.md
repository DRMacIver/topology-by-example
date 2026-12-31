---
name: '$\alpha_4$ for one target gives $\alpha_2$ for all pseudometrizable targets on strongly zero-dimensional domains'
kind: general
concerns:
  properties: [strongly-zero-dimensional, t1, nondegenerate, alpha-4, alpha-2, pseudometrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.two_of_strong
---
## Statement

Let $X$ be [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
and $Y$ be [nondegenerate](../properties/nondegenerate.md) and
[$T_1$](../properties/t1.md). If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then $C_p(X,Z)$
has [$\alpha_2$](../properties/alpha-2.md) for every
[pseudometrizable](../properties/pseudometrizable.md) space $Z$.

## Proof

Choose distinct $a,b\in Y$, so $Y\setminus\{b\}$ is a neighbourhood of
$a$. In the [two-value test](pointwise-alpha-tests.md), the function
$h(x)=d(F(x),G(x))$ is continuous. The two regions $h\le r$ and
$h\ge 2r$ are disjoint zero sets, witnessed by $\max(h-r,0)$ and
$\max(2r-h,0)$. Take a clopen set containing the first and missing the
second. The map equal to $a$ on it and $b$ elsewhere is the required
continuous test. $\blacksquare$
