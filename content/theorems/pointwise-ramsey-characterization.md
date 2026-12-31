---
name: 'Recognizing the Ramsey property by $\alpha_4$ in pointwise spaces'
kind: general
concerns:
  properties: [alpha-2, alpha-3, alpha-4, metrizable, totally-path-disconnected, strongly-zero-dimensional, pseudometrizable, ultrametrizable]
  operators: [pointwise-function-space]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.ramsey_iff_four
---
## Statement

Suppose at least one of the following holds.

1. $Y$ is metrizable and contains a path with distinct endpoints.
2. $X$ is strongly zero-dimensional and $Y$ is pseudometrizable.
3. $Y$ is ultrametrizable.

Then $C_p(X,Y)$ has the [Ramsey property](bisequential-ramsey.md)
if and only if it has [$\alpha_4$](../properties/alpha-4.md).
In particular these conditions are equivalent to each of $\alpha_2$
and $\alpha_3$.

## Proof

Ramsey selection [implies $\alpha_3$](ramsey-implies-alpha-3.md),
hence [$\alpha_4$](alpha-3-implies-alpha-4.md).

For the reverse implication, use the
[Ramsey test theorem](pointwise-ramsey-tests.md) with $Y$ itself
as the space of test values. In the first case a
[path gives the tests](pointwise-alpha-path-tests.md). In the
second case, [separate the two regions by a clopen set](pointwise-alpha-strong-tests.md).
In the third case, [the distance test itself is clopen](pointwise-alpha-ultrametrizable-target.md).
In the last two cases choose values at positive distance apart.
If all distances vanish, every sequence converges to every point
and the Ramsey condition holds with all indices.

These same tests [give $\alpha_2$](pointwise-alpha-tests.md) from
$\alpha_4$ whenever the target has two points at positive distance.
If all distances vanish, use the whole union of the rows.
Finally $\alpha_2$ [implies $\alpha_3$](alpha-2-implies-alpha-3.md).
$\blacksquare$
