---
name: Metrizing proper images of second countable metrizable spaces
kind: general
concerns:
  properties: [second-countable, metrizable, normal, t1]
status: lean
lean: TopologyByExample.metrizable_of_proper_surjective
---
## Statement

If $X$ is second countable and metrizable and $f:X\to Y$ is a
continuous closed surjection with compact fibres, then $Y$ is
metrizable. There is no separation assumption on $Y$.

## Proof

The target [has a countable base](proper-image-countable-base.md).
Its singletons are closed since each is the image of a closed
singleton. For disjoint closed sets $A,B\subseteq Y$, choose disjoint
open neighbourhoods $U,V$ of their inverse images in the normal
space $X$. Then
$$
Y\setminus f(X\setminus U),\qquad Y\setminus f(X\setminus V)
$$
are open neighbourhoods of $A,B$ respectively. They are disjoint,
since a fibre contained in both $U$ and $V$ would be empty. Thus $Y$
is normal and $T_1$, hence regular and Hausdorff. Apply
[Urysohn's metrization theorem](regular-t2-second-countable-implies-metrizable.md).
$\blacksquare$
