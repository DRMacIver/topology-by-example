---
name: Graphs that meet all transversal Cantor sets
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.nonempty_skeleton
concerns:
  properties: [contains-cantor-set]
references:
- {source: van-mill-1983-translations, locator: "§3", note: "for a transfinite construction of a subgroup that meets all closed uncountable sets"}
---
## Statement

Let $F$ be a countable field, with the norm in which every nonzero element has norm one. Let $W$ be the
vector space of measurable functions $[0,1]\to F$, where functions that agree almost everywhere are identified. The
norm $\|w\|$ is the Lebesgue measure of $\{w\ne0\}$. Write $\chi_t\in W$ for the indicator function of $[0,t]$.

Let $M'$ and $U$ be vector spaces over $F$ with Hausdorff topologies and at most $\mathfrak c$ elements, let
$M\subseteq M'$ be a linear subspace and let $K$ be a countable set with a distinguished element $*$. Put
$$
V=W^5\times M',\qquad E=(W^5\times M)^K\times U,\qquad \theta=\big((\chi_1,0,0,0,0),0\big)\in V .
$$
For $e\in E$ and $k\in K$ let $\pi_k(e)\in V$ be the coordinate of $e$ with index $k$, let $m(e)\in M$ be the component
in $M$ of $\pi_*(e)$, and let $\upsilon(e)\in U$ be the last coordinate. The $\pi_k$ are called the *visible
coordinates*.

Let $Q\colon M\to U$ be any function. For every $k\in K$ let $(a_{k,i})_{i\in A_k}$ be a countable linearly independent
family in $M$, and let $w_i\in U$ for $i\in A_*$. Then there are linear subspaces $B_k\subseteq V$ for
$k\in K$ and a linear map $\lambda\colon V\to U$ with the following properties.

1. If $(w,c)\in B_k$, then $c\in M$. Moreover $\theta\notin B_k$ and $(0,a_{k,i})\in B_k$ for $i\in A_k$.
2. $\lambda(\theta)=0$, and $\lambda(0,a_{*,i})=w_i$ for $i\in A_*$.
3. Let $\varphi\colon\{0,1\}^{\mathbb N}\to E$ be continuous with all maps $\pi_k\circ\varphi$ injective. Then there is
   a $z$ for which $e=\varphi(z)$ satisfies
   $$\pi_k(e)\in B_k\ \text{ for all }k\in K,\qquad \upsilon(e)=Q(m(e))+\lambda(\pi_*(e)).$$
4. Let $\varphi$ be as in 3, let $k\in K$ and let $y\colon\{0,1\}^{\mathbb N}\to V$ be continuous such that
   $y-t\,(\pi_k\circ\varphi)$ is injective for every $t\in F$. Then there is a $z$ as in 3 for which in
   addition $y(z)$ is not in the span of $B_k\cup\{\theta\}$.

## Proof

*Cardinalities.* The space $W$ is separable. Indeed, the measurable sets can be approximated in measure by
finite unions of rational intervals, so the functions that take finitely many values, each on such a
union, are dense, and they form a countable set. A separable metric space has at most $\mathfrak c$ points. So $V$ and $E$ have at most
$\mathfrak c$ points. A continuous map from the Cantor set $C=\{0,1\}^{\mathbb N}$ into a Hausdorff space is
determined by its values on a countable dense set. Hence there are at most $\mathfrak c$ continuous maps
from $C$ to $E$ or to $V$.

A *request* is a map $\varphi$ as in 3, or a triple $(\varphi,k,y)$ as in 4. There are at most $\mathfrak c$
requests. List them, with repetitions if necessary, as $(r_\xi)_{\xi<\mathfrak c}$, and write $\varphi_\xi$ for the map in $r_\xi$,
and $k_\xi,y_\xi$ for the further entries if $r_\xi$ is of the second kind. If there is no request, take for $B_k$ the span of the vectors $(0,a_{k,i})$ below.

*The choice of points.* By recursion on $\xi<\mathfrak c$ we choose $z_\xi\in C$. Put $p_\eta=\varphi_\eta(z_\eta)$
for $\eta<\xi$. For $k\in K$ let $S_k^\xi$ be the span in $V$ of $\theta$, the vectors $(0,a_{k,i})$, the vectors
$\pi_k(p_\eta)$ with $\eta<\xi$, and the vectors $y_\eta(z_\eta)$ with $\eta<\xi$ and $k_\eta=k$. We require the following.

- $\pi_k(\varphi_\xi(z_\xi))\notin S_k^\xi$ for all $k\in K$.
- If $r_\xi$ is of the second kind and $k=k_\xi$, then
  $y_\xi(z_\xi)-t\,\pi_k(\varphi_\xi(z_\xi))\notin S^\xi_k$ for all $t\in F$.

These are countably many conditions. Since $F$ is countable, $S_k^\xi$ has fewer than $\mathfrak c$ elements. The maps
$\pi_k\circ\varphi_\xi$ and $y_\xi-t(\pi_k\circ\varphi_\xi)$ are injective, so each condition
excludes fewer than $\mathfrak c$ points of $C$. By König's theorem $\mathfrak c$ is not the supremum of countably many
smaller cardinals, so countably many sets of size less than $\mathfrak c$ do not cover $C$. Thus a suitable $z_\xi$ exists.

*Independence.* Fix $k$. The vector $\theta$ and the vectors $(0,a_{k,i})$ are linearly independent, because $\chi_1\ne0$. Order the
remaining vectors by their index, and for each $\xi$ put $\pi_k(p_\xi)$ before $y_\xi(z_\xi)$ if $k_\xi=k$.
By the two conditions none of these vectors lies in the span of its predecessors. So all
the vectors
$$
\theta,\quad (0,a_{k,i})\ (i\in A_k),\quad \pi_k(p_\xi)\ (\xi<\mathfrak c),\quad y_\xi(z_\xi)\ (k_\xi=k)
$$
together are linearly independent.

*The subspaces and the linear map.* Let $B_k$ be the span of the vectors $(0,a_{k,i})$ and
$\pi_k(p_\xi)$. Their second components belong to $M$. By independence $\theta\notin B_k$, and $y_\xi(z_\xi)$
does not belong to the span of $B_k\cup\{\theta\}$ if $k_\xi=k$. This gives the first property. Also by independence there is a linear map
$\lambda\colon V\to U$ with
$$
\lambda(\theta)=0,\qquad \lambda(0,a_{*,i})=w_i,\qquad \lambda(\pi_*(p_\xi))=\upsilon(p_\xi)-Q(m(p_\xi)).
$$
For a request $r_\xi$ the point $e=p_\xi$ satisfies the conditions in 3, and in 4 if the request is of the second kind. $\blacksquare$
