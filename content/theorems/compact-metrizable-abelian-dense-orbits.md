---
name: Dense orbits of an abelian homeomorphism group on a compact metrizable space
kind: general
status: lean
lean: TopologyByExample.HomeoGroups.homogeneous_of_dense_orbits
concerns:
  properties: [compact, metrizable, abelian-homeomorphism-group, finitely-many-orbits, homogeneous]
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space with
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
and [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).
If every orbit is dense in $X$, then $X$ is [homogeneous](../properties/homogeneous.md).

## Proof

Fix $x,y\in X$ and a compatible metric $d$. Write $G$ for the
homeomorphism group. We show that whenever $u_n\in G$ and $u_n(x)\to y$,
the maps $u_n$ and their inverses converge uniformly.

*An open set with small images.* Fix $\varepsilon>0$. There is a countable
family of continuous maps $f_n:X\to X$ (allowing repetitions) approximating every continuous map
uniformly within $\varepsilon/2$. Indeed, take a countable base of $X$
and a finite cover of $X$ by open balls of diameter less than $\varepsilon/2$.
Consider the countably many finite covers by basic sets with one of these
balls assigned to each member. Whenever possible, choose a continuous map
taking each member into its assigned ball. Every continuous map satisfies
such a prescription, by compactness applied to basic sets inside inverse
images of balls. The chosen map for that prescription approximates it as
required.

Let $S$ be a finite set meeting every orbit. For $s\in S$ and $n\in\mathbb N$
form the closed set
$$
A_{s,n}=\{z\in X:d(gz,f_n(gs))\le\varepsilon/2\text{ for every }g\in G\}.
$$
These sets cover $X$. Indeed, write $z=h(s)$ with $h\in G$ and approximate
$h$ by $f_n$. Then $gz=h(gs)$ by commutativity. By the
[Baire category theorem](completely-metrizable-implies-baire.md), applied
to the complete metric $d$, one $A_{s,n}$ contains a nonempty open set
$U$. The triangle inequality shows that $gU$ has diameter at most
$\varepsilon$ for every $g\in G$.

*Taking limits.* By density choose $u_n\in G$ with $u_n(x)\to y$ and
$g\in G$ with $gy\in U$. For all sufficiently large $m,n$, both
$gu_m(x)$ and $gu_n(x)$ lie in $U$. Applying $kg^{-1}$ for arbitrary
$k\in G$ and using commutativity gives
$$
d(u_m(kx),u_n(kx))\le\varepsilon.
$$
The same bound holds throughout $X$ by density of the orbit of $x$ and
continuity. Thus $(u_n)$ is uniformly Cauchy. So are the inverses, since
every $z$ has the form $u_mu_n(w)$ and then
$d(u_m^{-1}z,u_n^{-1}z)=d(u_nw,u_mw)$.

Completeness gives continuous uniform limits $u,v$ of the two sequences.
For each $z$, uniform convergence and continuity give
$u(v(z))=\lim_n u_n(u_n^{-1}(z))=z$ and
$v(u(z))=\lim_n u_n^{-1}(u_n(z))=z$.
Thus $u$ is a homeomorphism taking $x$ to $y$. $\blacksquare$
