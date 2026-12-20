---
value: true
status: lean
lean: TopologyByExample.CWGTwo.simply
---
We exhibit two bundles over spheres and apply van Kampen to each. Let
$H$ be the stabiliser of $p$ in $G_2$ and $K$ the stabiliser of $q$ in $H$.
Use the unit spheres $S^6$ in $e^\perp$ and $S^5$ in
$\langle e,p\rangle^\perp$. The orbit maps are
$$
P:G_2\to S^6,\quad P(g)=gp,\qquad
Q:H\to S^5,\quad Q(h)=hq.
$$

*The fibres.* By the [description by frames](compact.md), any
$i\in S^6$ occurs as $gp$. Choose $j$ of norm one perpendicular to
$e,i$, then $k$ of norm one perpendicular to $e,i,j,ij$.
The last four vectors are orthonormal, so the choices of $k$ form
a three-sphere. Taking $i=p$ gives all values of $Q$, and fixing
$i=p,j=q$ identifies $K$ homeomorphically with a three-sphere by
$g\mapsto gr$. The fibres of $P$ and $Q$ are left cosets of $H$ and
$K$, respectively.

*Local sections.* Near $p$ choose $j$ by projecting $q$ onto
$\langle e,i\rangle^\perp$ and normalising. Then project $r$ onto
$\langle e,i,j,ij\rangle^\perp$ and normalise to obtain $k$.
The projection formulas in these orthonormal lists are continuous.
At $i=p$ the projections are $q$ and $r$, so both remain nonzero
near $p$. This gives a continuous section of $P$. With $i=p$ fixed and
$j$ near $q$, the same choice of $k$ gives a section of $Q$.

For either orbit map, write $u$ for its pole ($p$ or $q$).
If a section $\sigma$ is defined for $x\ne -u$ with $|x-u|^2<b$,
one can obtain a section for $x\ne -u$ with $|x-u|^2<2b$.
Put $m=(u+x)/|u+x|$. Then
$$
|m-u|^2=|x-m|^2=2-|u+x|\le |x-u|^2/2,
$$
using $|x-u|^2+|x+u|^2=4$ and $|u+x|\le 2$. For
$g=\sigma(m)$, the point $g^{-1}x$ is as close to $u$ as $x$
is to $m$. Both $m$ and $g^{-1}x$ are different from $-u$.
Thus $g\sigma(g^{-1}x)$ depends continuously on $x$ and takes
$u$ to $x$. Finitely many doublings starting with a sufficiently
small cap give a section $n$ off $-u$. Choose an element $a$
taking $u$ to $-u$. Then $s(x)=a^{-1}n(ax)$ is a section off $u$.

*Simple connectivity.* Over either punctured sphere the section
$\sigma$ gives the homeomorphism $(x,f)\mapsto\sigma(x)f$ from
the product with the stabiliser, with inverse
$g\mapsto(gu,\sigma(gu)^{-1}g)$ by [continuity of the group
operations](admits-topological-group-structure.md). The punctured
sphere is contractible by stereographic projection. The overlap in
the base is a sphere minus two opposite poles, homeomorphic to a
punctured Euclidean space of dimension $5$ or $6$, hence path connected.

Start with $Q$. Its fibre is a
[simply connected three-sphere](../three-sphere/simply-connected.md).
Thus the two open pieces of $H$ above the punctured spheres are simply
connected and their intersection is path connected. Van Kampen gives simple
connectivity of $H$. Applying the same argument to $P$ with fibre $H$
gives simple connectivity of $G_2$. $\blacksquare$
