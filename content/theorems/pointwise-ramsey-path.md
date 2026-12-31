---
name: 'A path in the target makes $\alpha_4$ give the Ramsey property in pointwise function spaces'
kind: general
concerns:
  properties: [alpha-4, t1, totally-path-disconnected, pseudometrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ramsey_of_path
---
## Statement

Let $Y$ be a [$T_1$](../properties/t1.md) space containing a path with
distinct endpoints. If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ has [$\alpha_4$](../properties/alpha-4.md), then $C_p(X,Z)$
has the [Ramsey property](bisequential-ramsey.md) for every
[pseudometrizable](../properties/pseudometrizable.md) space $Z$.

## Proof

Take the endpoints $a,b$ of such a path. The complement of $\{b\}$
is a neighbourhood of $a$. The [path construction](pointwise-alpha-path-tests.md)
supplies the two-value tests for every compatible pseudometric on $Z$,
so the [Ramsey test theorem](pointwise-ramsey-tests.md) applies.
$\blacksquare$
