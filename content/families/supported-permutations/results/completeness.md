---
name: 'Čech-completeness and the Polish property'
order: 20
status: lean
lean: TopologyByExample.PointwisePerm.Data.completeness
---
## Statement

The following are equivalent.

1. $I$ is countable and $G=\operatorname{Sym}(I)$.
2. $G$ is Polish.
3. $G$ is Čech-complete.

## Proof

*The countable full group is Polish.* Its [closed representation](pairs.md)
is in a countable product of countable discrete spaces, which is
Polish. Every Polish space is Čech-complete.

*Čech-completeness implies the first condition.* Every Čech-complete
space is of pointwise countable type, so the [compact set criterion](countable-type.md)
forces $I$ to be countable. By [finite approximation](approximation.md),
$G$ is dense in $\operatorname{Sym}(I)$. Čech-completeness makes
it a $G_\delta$ in this Hausdorff extension. The full group is
[strongly Choquet](../values/strongly-choquet.md), hence Baire.
Every translate of $G$ is a dense $G_\delta$ as well, so it meets
$G$. This is possible only if $G$ is the whole group. $\blacksquare$
