---
value: false
status: lean
lean: TopologyByExample.CWComplexes.theta_interval_not_homogeneous
---
Let $E$ be an open edge of the theta graph and $x\in E$. The set
$E\times[0,1)$ is open in the cylinder and homeomorphic to the half-plane
$\mathbb R\times[0,\infty)$. Put $b=(x,0)$ and $c=(x,1/2)$.

The point $b$ has arbitrarily small half-disc neighbourhoods $U$, and
$U\setminus\{b\}$ is star-shaped about a point of $U$ off the boundary
line, hence contractible. The point $c$ has an open disc neighbourhood
$D$. For every neighbourhood $V\subseteq D$ of $c$ the set $V\setminus\{c\}$
is not contractible: it contains a small circle around $c$, which is not
null-homotopic in $D\setminus\{c\}$ and so not in $V\setminus\{c\}$.

If a homeomorphism $h$ took $b$ to $c$, choose a half-disc $U$ at $b$ with
$h(U)\subseteq D$. Then $h(U)\setminus\{c\}$ would be homeomorphic to the
contractible set $U\setminus\{b\}$, which is impossible. So the cylinder is
not homogeneous. $\blacksquare$
