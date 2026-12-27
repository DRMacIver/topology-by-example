---
name: A contractible space of compact subsets with a height bound
kind: general
concerns:
  properties: [compact, metrizable, contractible]
status: lean
lean: TopologyByExample.WeightedSubsetCone.compact_metrizable_contractible
---
## Statement

Fix a point $p$ of a compact metric space $C$ and a real number $m\le 1$.
Take all pairs $(s,K)$ with $m\le s\le 1$ and $K$ a compact subset
of $C$ containing $p$ and [admissible at height $s$](weighted-sets-closed.md).
Give these pairs the subspace topology from $[m,1]\times\mathcal K(C)$
with the Vietoris topology in the second factor. Identify all pairs at
height one to an *apex*. Call the quotient $X_m$ the *weighted subset cone*.
Below the apex call $K$ the *support* of the point $(s,K)$.
The *spine* consists of the points $\sigma(s)$ represented by $(s,\{p\})$.

Then $X_m$ is compact, metrizable and [contractible](../properties/contractible.md).
It has more than one point if $m<1$.

## Proof

*Compactness of the supports.* Let $\mathcal K_p$ consist of the compact
subsets of $C$ containing $p$. Associate to $K\in\mathcal K_p$ the
function $e(K)=d(\cdot,K)$ in the space of continuous real functions
on $C$ with the uniform norm. This is an embedding. Indeed, the zero
set recovers $K$. At each $x$, the condition $d(x,K)<r$ means that
$K$ meets an open ball, and $d(x,K)>r$ for $r\ge0$ means that $K$
lies outside a closed ball. Thus evaluation at $x$ is continuous.
The functions are $1$-Lipschitz, so bounds on a finite $\delta$-net
give uniform bounds with an additional error of at most $2\delta$.
Conversely, uniform closeness preserves membership in each subbasic
neighbourhood of $K$. For $K\subseteq U$ with $U$ open and proper,
use the positive distance between $K$ and $C\setminus U$.
For $K\cap U\ne\varnothing$, take a ball in $U$ centred at a point of
$K$ and use the value at its centre.

From any sequence of these uniformly bounded functions we can extract
a subsequence converging on a countable dense set, by taking successive
subsequences and then the diagonal. The finite net estimate gives
uniform convergence to a nonnegative $1$-Lipschitz function $f$ with
$f(p)=0$. Put $L=f^{-1}(0)$. For every $x\in C$ we have
$f(x)\le d(x,L)$. For the reverse inequality take nearest points to
$x$ in the corresponding compact sets. A subsequence of these points
converges to a point of $L$ at distance $f(x)$ from $x$, by uniform
convergence. Thus $f=e(L)$. This gives sequential compactness, hence
compactness, of the image in the uniform metric.

*The quotient.* The admissible pairs form a
[closed subset](weighted-sets-closed.md) of $[m,1]\times\mathcal K_p$.
The continuous map
$$
(s,K)\longmapsto (s,(1-s)e(K))
$$
identifies precisely the pairs at height one. Being a map from a
compact space onto a Hausdorff image, it realises the quotient as a
compact metric space. Below the apex, dividing the second coordinate
by $1-s$ recovers the embedded support continuously.

*Contraction.* Increasing the height preserves admissibility. In the
displayed coordinates the homotopy
$$
(s,w)\longmapsto (1-(1-u)(1-s),(1-u)w),\qquad 0\le u\le1,
$$
therefore contracts the cone to its apex. The spine contains every
height in $[m,1]$, giving distinct points when $m<1$. $\blacksquare$
