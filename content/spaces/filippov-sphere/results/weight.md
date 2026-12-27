---
name: Weight
status: lean
lean: TopologyByExample.FilippovSphere.weight_eq
---
## Statement

The weight of $X$, the least infinite cardinal bounding the size of an open base, is $\mathfrak c$.

## Proof

By [separability](../hereditarily-separable.md) there is a countable dense subset $E$. The sets $\operatorname{int}\overline A$ for $A\subseteq E$ form a base. Indeed, given a point $x$ in an open set $V$, take an open neighbourhood $W$ of $x$ with $\overline W\subseteq V$ by regularity of [compact](../compact.md) [Hausdorff](../t2.md) spaces. Then $A=E\cap W$ has closure $\overline W$, as required. Thus the weight is at most $\mathfrak c$. It is uncountable by [failure of second countability](../second-countable.md), so the continuum hypothesis gives equality. $\blacksquare$
