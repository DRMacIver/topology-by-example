---
value: true
status: lean
lean: TopologyByExample.CWConnectedSum.Projective.cw
---
Choose the corner $u_0=(1,1,1,1)$ of $D^4$. The two coordinates of
$u_0$ in $D^1\times D^3$ are both boundary points, so
$\psi(u_0)=(s_1,s_3)$. Take $p=c(u_0,1)$ and $q=c(u_0,0)$ as vertices.
The two-sphere $A\times\{y\}$ contributes a two-cell, with boundary
collapsed to $p$. In $\{x\}\times B$ the horizontal circle contributes
a one-cell and the vertical three-sphere a three-cell, each with
boundary collapsed to $q$. In each of these spheres the whole complement
of its vertex is a single open cell.

The open cylinder $0<t<1$ is disjoint from both ends. Its points have
unique parameters by the [radial description](results/charts.md).
Use $t\mapsto c(u_0,t)$ for a second edge, joining $q$ to $p$.
For the last cell take $D^1\times D^3$ and the map
$$
(r,v)\longmapsto c\bigl(g(v),(r+1)/2\bigr),
$$
where $g:D^3\to\partial D^4$ collapses the boundary to $u_0$
and maps the interior homeomorphically onto its complement.
Such a map exists because $\partial D^4$ is a three-sphere, by
radial projection, and a rotation can move its marked point to any
prescribed point. The open four-cell consists exactly of the remainder
of the open cylinder. The boundary goes to the two ends when $r=\pm1$
or to the joining edge when $v\in\partial D^3$.

These seven characteristic maps are continuous. Each maps its interior
injectively and its boundary to lower-dimensional cells. To see that
each interior map is an embedding, restrict the closed map from its
compact disk to the full preimage of the open cell. This restriction
is a closed bijection onto its image. Finally the finite disjoint union
of the closed disks maps continuously onto $M$. This is a quotient
map by compactness and Hausdorffness, giving the weak topology. $\blacksquare$
