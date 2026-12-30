---
name: Strong collectionwise normality detected by cocountable squares
kind: general
concerns: {properties: [strongly-collectionwise-normal, normal, locally-countable]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.strong_iff
---
## Statement

Let $X$ be a [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
space in which uncountable closed sets intersect and every countable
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
a countable clopen set $K$. It is normal and paracompact, hence
strongly collectionwise normal. Take a diagonal neighbourhood in
$K^2$ whose relational square lies in $R$. Its union with
$(X\setminus K)^2$ is a diagonal neighbourhood in $X^2$ with
relational square contained in $R$. $\blacksquare$
