---
name: A regular separating level on a surface
kind: general
concerns: {properties: [t2, compact, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Surface.Atlas.cut
---
## Statement

Let $X$ be a [Hausdorff](../properties/t2.md) space and let
$D\subseteq X$ be open with an atlas of plane charts having $C^2$
changes of coordinates. Let $L\subseteq D$ and $K\subseteq X$ be
[compact](../properties/compact.md), and let $O$ be an open
neighbourhood of $L$ in $X$.

There is a continuous $f\colon X\to\mathbb R$, of class $C^2$
in the atlas, with $f>1$ on $L$ and $f<1$ on $K\setminus O$.
Every $x\in K$ with $f(x)=1$ lies in $D$ and has $df_x\ne 0$.

## Proof

About each point of $D$ take a small closed coordinate disc and
a smooth bump equal to one on a neighbourhood of that disc and
zero outside a slightly larger compact disc in the same chart.
Extend the bump by zero over $X$. For points of $L$ take both
discs in $O$. Choose finitely many of the smaller discs covering
$L$ and let $f_0$ be twice the sum of their nonnegative bumps.
Then $f_0\ge 2$ on $L$ and $f_0=0$ outside $D\cap O$.

Cover the compact set $K\cap\{f_0\ge 1/2\}$ by finitely many
more such coordinate discs in $D$. We make the level at one
regular on one disc at a time. Given the current function $g$,
in the coordinates $(u,v)$ of the next disc add
$$
\beta(u,v)(au+bv+c)
$$
where $\beta$ is its bump. Extend the added term by zero.
The forbidden triples $(a,b,c)$ on the disc lie in the image of
$$
(u,v)\longmapsto(-g_u,-g_v,1-g+ug_u+vg_v).
$$
This map is $C^1$, so the Hausdorff dimension of the image is at
most two and its complement is dense in $\mathbb R^3$.

The condition that either the value differs from one or the
derivative is nonzero is open jointly in the parameters and
the point of $D$. By compactness of the earlier discs it persists
on them under all sufficiently small perturbations. We can also
keep the total change on $K\cup L$ less than $1/2$, since the
changes are jointly continuous there and there are only finitely
many steps. This preserves the two strict inequalities and
excludes any new level points of $K$ outside the covered set.
$\blacksquare$
