---
name: Strong collectionwise normality detected by cocountable squares
kind: general
concerns: {properties: [strongly-collectionwise-normal, normal, locally-countable]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.strong_iff
---
## Statement

Let $X$ be a [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
space in which any two uncountable closed sets intersect and every countable
set is contained in a countable clopen set. Then $X$ is
[strongly collectionwise normal](../properties/strongly-collectionwise-normal.md)
if and only if every neighbourhood of its diagonal contains
$(X\setminus D)^2$ for some countable $D$.

## Proof

Given a diagonal neighbourhood $R$, take two successive relational
square roots using strong collectionwise normality. The fourth
power of the resulting diagonal neighbourhood is contained in
$R$ and [contains a cocountable square](intersecting-closed-sets-diagonal.md).

Conversely, suppose $(X\setminus D)^2\subseteq R$. Enlarge $D$ to
a countable clopen set $K$. It is normal and $T_1$, hence regular, and it is
[Lindelöf](countable-implies-lindelof.md), so it is
[paracompact](regular-lindelof-implies-paracompact.md). It is therefore
[fully $T_4$](normal-paracompact-implies-fully-t4.md) and
[strongly collectionwise normal](fully-t4-implies-strongly-collectionwise-normal.md).
Take a diagonal neighbourhood in
$K^2$ whose relational square lies in $R$. Its union with
$(X\setminus K)^2$ is a diagonal neighbourhood in $X^2$ with
relational square contained in $R$. $\blacksquare$
