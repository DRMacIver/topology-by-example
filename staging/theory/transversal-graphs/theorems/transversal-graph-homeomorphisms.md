---
name: Homeomorphisms of transversal graphs of quadratic functions
kind: general
status: lean
lean: TopologyByExample.SharpGraphs.exists_moves
concerns:
  properties: [uniquely-homogeneous]
references:
- {source: van-mill-1983-translations, locator: "Theorem 3.1", note: "for a subgroup whose homeomorphisms are translations"}
---
## Statement

Use the notation $F,W,V,E,\theta,\pi_k,m,\upsilon$ of the
[construction of transversal graphs](transversal-graph-construction.md). Suppose that $M'$ is completely metrizable, that
addition, negation and multiplication by each scalar are continuous in $M'$ and $U$, and that $M$ and $U$ are
[path connected](../properties/path-connected.md). Let $Q\colon M\to U$ satisfy
$$
Q(a+c)=Q(a)+Q(c)+\beta(a,c),\qquad Q(ta)=t^2Q(a)\qquad(a,c\in M,\ t\in F)
$$
for a function $\beta\colon M\times M\to U$ that is continuous in the second variable. Let $B_k$ and $\lambda$ be
given by the construction for $Q$. Let $R\subseteq K$, where $Q=0$ and $\beta=0$ if $*\in R$. Let
$X\subseteq E$ be the set of all $e$ with $\upsilon(e)=Q(m(e))+\lambda(\pi_*(e))$ such that
$$
\pi_k(e)\in B_k\ \text{ for } k\in K\setminus R,\qquad \pi_k(e)\in B_k\cup(B_k+\theta)\ \text{ for } k\in R .
$$
For $x\in X$ and $k\in K$ let $\varepsilon_k(x)=1$ if $\pi_k(x)\in B_k$, and $\varepsilon_k(x)=-1$ otherwise. For $x,y\in X$ let $T_x(y)\in E$
be the point with
$$
\pi_k(T_x(y))=\varepsilon_k(x)\,\pi_k(y)+\pi_k(x),\qquad
\upsilon(T_x(y))=\varepsilon_*(x)\,\upsilon(y)+\beta(m(x),m(y))+\upsilon(x).
$$
Then $0\in X$, and every $T_x$ is a homeomorphism from $X$ to $X$ with $T_x(0)=x$.

Suppose moreover that every $k\in K$ satisfies one of the following conditions.

1. $k\in R$.
2. $F$ has two elements.
3. $k=*$, and there is a sequence $m_n\to0$ in $M$ with $(0,m_n)\in B_*$ and $\lambda(0,m_n)=-Q(m_n)$ such that
   for $t\in F$ the sequence $t\,Q(m_n)$ tends to $0$ only if $t=0$.

Then every homeomorphism $f$ from $X$ to $X$ is equal to $T_{f(0)}$.

## Proof

Write $B_k^R=B_k\cup(B_k+\theta)$ for $k\in R$ and $B_k^R=B_k$ for $k\notin R$. We have $Q(0)=0$ since $Q$ is homogeneous of degree
two, so $0\in X$. A point of $X$ is determined by its visible coordinates, and any choice of visible coordinates in the sets
$B_k^R$ belongs to a point of $X$.

*The maps $T_x$.* If $\pi_k(x)\in B_k$, then translation by $\pi_k(x)$ maps $B_k^R$ to itself. If
$\pi_k(x)=b+\theta$ with $b\in B_k$, then $v\mapsto-v+b+\theta$ exchanges $B_k$ and $B_k+\theta$. So the
visible coordinates of $T_x(y)$ lie in the sets $B^R_k$. If $\varepsilon_*(x)=1$, then
$$
Q(m(y)+m(x))+\lambda(\pi_*(y)+\pi_*(x))=\upsilon(y)+\upsilon(x)+\beta(m(x),m(y)),
$$
and if $\varepsilon_*(x)=-1$, then $*\in R$, both $Q$ and $\beta$ vanish, and
$\lambda(-\pi_*(y)+\pi_*(x))=-\upsilon(y)+\upsilon(x)$. In both cases $T_x(y)\in X$. Since $\beta$ is continuous in the second variable,
$T_x$ is continuous. Let $x'\in X$ be the point with $\pi_k(x')=-\varepsilon_k(x)\pi_k(x)$ for all $k$. If
$\pi_k(x)\in B_k$, then also $\pi_k(x')\in B_k$, and otherwise $\pi_k(x')=\pi_k(x)$. So $\varepsilon_k(x')=\varepsilon_k(x)$. Comparing
visible coordinates we find that $T_{x'}T_x$ and $T_xT_{x'}$ are the identity. Hence $T_x$ is a homeomorphism, and
$T_x(0)=x$.

*Self-maps are affine in the visible coordinates.* We check the hypotheses of the theorem on
[continuous self-maps](transversal-sets-affine-maps.md) for $X\subseteq E$ and the maps $\pi_k\colon E\to V$.

- The space $V=W^5\times M'$ is completely metrizable, because $W$ is complete. Indeed, every Cauchy sequence in $W$ has a subsequence $(w_n)$
  with $\|w_{n+1}-w_n\|\le2^{-n}$. The measures of the sets $\{w_{n+1}\ne w_n\}$ have a finite sum, so almost every point belongs to only finitely many of
  them. At such a point $w_n$ is eventually constant. The eventual value defines a limit.
- The first hypothesis follows from the third property in the construction, because $B_k\subseteq B_k^R$.
- The second follows from the fourth property, because $\pi_k(X)$ is contained in the span of $B_k\cup\{\theta\}$.
- For tripod families use the [theorem on products with fifth powers](tripod-families-in-products.md), with $W_k=W$, $M_k=M$ and
  $g_k(t)=\chi_t$ for $t\in[0,1]$, extended to be constant on $(-\infty,0]$ and on $[1,\infty)$. The space $W$ is path connected, as $t\mapsto\chi_tw$ is a path from $0$ to $w$
  by $\|\chi_tw-\chi_sw\|\le|t-s|$.

Every $B_k$ contains a nonzero vector. To see this apply the theorem on
[nearby points](transversal-graph-nearby-points.md) to a point whose visible coordinates have $\chi_1$ as their third entry. A point of $X$ may have any
element of $B_k$ as its coordinate with index $k$ and zero as the other visible coordinates. So $\pi_k$ is not constant on $X$.

*Homeomorphisms that fix $0$.* Let $f$ be a homeomorphism with $f(0)=0$, and let $k\in K$. There are $t\in F$ and $c\in V$ with
$\pi_k(f(x))=t\,\pi_k(x)+c$ for all $x\in X$. Taking $x=0$ we get $c=0$. Since $f$ is surjective and $\pi_k$ is not
constant, $t\ne0$. We show that $t=1$.

1. *If $k\in R$.* Then $\theta\in\pi_k(X)$, so $t\theta\in B_k\cup(B_k+\theta)$. Since $\theta\notin B_k$ and $t\neq0$, we have
   $t\theta\notin B_k$. So $(t-1)\theta\in B_k$, and $t=1$.
2. *If $F$ has two elements.* Then $t=1$ since $t\ne0$.
3. *If $k=*$ and $(m_n)$ is a sequence as above.* Let $y_n\in X$ be the point with $\pi_*(y_n)=(0,m_n)$ and the other visible coordinates zero. Then
   $\upsilon(y_n)=Q(m_n)+\lambda(0,m_n)=0$, and so $y_n\to0$. Hence $f(y_n)\to0$. But
   $$
   \upsilon(f(y_n))=Q(tm_n)+\lambda(0,tm_n)=(t^2-t)\,Q(m_n).
   $$
   So $t^2-t=0$, and $t=1$.

Hence $f$ preserves all visible coordinates, and $f$ is the identity.

*All homeomorphisms.* For a homeomorphism $f$ put $x=f(0)$. Then $T_x^{-1}\circ f$ fixes $0$, so it is the identity, and $f=T_x$.
$\blacksquare$

Under these assumptions $X$ is [uniquely homogeneous](../properties/uniquely-homogeneous.md). The homeomorphism $T_yT_x^{-1}$ maps $x$ to $y$. If a homeomorphism $h$ maps $x$ to
$y$, then $hT_x$ maps $0$ to $y$, so that $hT_x=T_y$.
