---
name: Closed images of spaces with point-finite neighbourhood assignments
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
concerns:
  properties: [metacompact]
---
## Statement

Suppose each $x\in X$ is assigned an open neighbourhood $A_x$ and each
point of $X$ belongs to $A_x$ for only finitely many indices $x$. If
$q:X\to Y$ is a closed surjection, then $Y$ is metacompact.

## Proof

For $y\in Y$ let $O_y$ be the union of $A_x$ over all $x\in q^{-1}(y)$.
This open set contains the entire fibre. Since $q$ is closed,
$B_y=Y\setminus q(X\setminus O_y)$ is an open neighbourhood of $y$.
Fix $z\in Y$ and $w\in q^{-1}(z)$. If $z\in B_y$, then $w\in O_y$,
so there is some $x$ with $q(x)=y$ and $w\in A_x$. Only finitely many
$x$ satisfy the latter condition. Thus $z$ belongs to only finitely many
of the indexed sets $B_y$.

Given an open cover of $Y$, intersect each $B_y$ with one cover member
containing $y$. These intersections form a point-finite open refinement.
$\blacksquare$
