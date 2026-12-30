---
name: Perfect normality from countable closure differences
kind: general
concerns: {properties: [perfectly-normal, t1, zero-dimensional]}
status: lean
lean: TopologyByExample.UltrafilterRows.AlmostClosure.perfect
---
## Statement

Suppose $X$ is [T₁](../properties/t1.md) and admits a continuous
injection into a second-countable [perfectly normal](../properties/perfectly-normal.md)
space $Y$. If both spaces are [zero-dimensional](../properties/zero-dimensional.md)
and the [closure differences](countable-closure-difference.md)
are countable, $X$ is perfectly normal.

## Proof

[Ultranormality](countable-closure-difference-subspaces.md)
gives normality. For closed $F$ we have
$$
F=e^{-1}[\overline{e[F]}]\cap (X\setminus D(F)).
$$
The first factor is a $G_\delta$ by perfect normality of $Y$ and
continuity of $e$. The second is a $G_\delta$ since singletons
are closed and $D(F)$ is countable. $\blacksquare$
