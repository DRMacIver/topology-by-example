---
name: 'Ramsey selection from paths in a testing target'
kind: general
concerns:
  properties: [alpha-4, t1, totally-path-disconnected, pseudometrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ramsey_of_path
---
## Statement

If $Y$ is $T_1$ and contains a path with distinct endpoints,
then $\alpha_4$ of $C_p(X,Y)$ implies the
[Ramsey property](bisequential-ramsey.md) of $C_p(X,Z)$ for every
pseudometrizable space $Z$.

## Proof

Take the endpoints $a,b$ of such a path. The complement of $\{b\}$
is a neighbourhood of $a$. The [path construction](pointwise-alpha-path-tests.md)
supplies the two-value tests for every compatible pseudometric on $Z$,
so the [Ramsey test theorem](pointwise-ramsey-tests.md) applies.
$\blacksquare$
