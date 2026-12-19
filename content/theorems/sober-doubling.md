---
name: Doubling a sober $T_1$ space
kind: general
concerns: {properties: [sober, t1]}
status: lean
lean: TopologyByExample.EvaluationGlue.sober_double
---
## Statement

If $Y$ is a [sober](../properties/sober.md) [$T_1$ space](../properties/t1.md)
and $S\subseteq Y$, the quotient of $Y\sqcup Y$ obtained by identifying
the two copies of each point of $S$ is sober.

## Proof

Each singleton in the quotient has a finite inverse image in $Y\sqcup Y$.
This inverse image is closed, so the quotient is $T_1$.

The map sending both copies of $y$ to $y$ induces a continuous projection
from the quotient to $Y$. Each fibre has one or two points and hence is
discrete. Thus [sobriety follows from the projection](sober-discrete-fibres.md).
$\blacksquare$
