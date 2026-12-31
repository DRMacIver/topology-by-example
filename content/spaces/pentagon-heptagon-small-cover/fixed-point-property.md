---
value: true
status: lean
lean: TopologyByExample.PolygonCover.fixedPoint
---
Let $f\colon X\to X$ be continuous. By
[path connectedness](path-connected.md) and
[vanishing outside degrees zero and two](results/rational-bounds.md),
its Lefschetz number is
$$
L(f)=1+\operatorname{tr}(f_*\mid H_2(X;\mathbb Q)).
$$
The [trace in degree two](results/rational-homology.md) cannot be $-1$.
Thus $L(f)\ne 0$, and the Lefschetz fixed point theorem for
[compact](compact.md) [CW complexes](cw-complex.md) gives a fixed
point. $\blacksquare$
