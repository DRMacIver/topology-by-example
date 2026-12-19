---
name: A Hausdorff retract of the Kolmogorov quotient of a pseudonormal space
kind: general
concerns:
  properties: [pseudonormal, t2, has-closed-point]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.SmallClassRetraction.retraction
---
## Statement

Let $X$ be [pseudonormal](../properties/pseudonormal.md). Suppose the
closure of each point is compact and each class of topologically
indistinguishable points is countable. The closed points of the
[Kolmogorov quotient](../operators/kolmogorov-quotient.md) $Q$ form
a Hausdorff retract $Y$ of $Q$. The retraction sends each point to a
specialisation of it and is a homotopy equivalence.

## Proof

Under the quotient map $q$, a countable set has countable inverse image.
Given disjoint closed sets in $Q$, one countable, separate their inverse
images by disjoint open sets in $X$. These open sets are unions of
indistinguishability classes, so their images are disjoint and open.
Thus $Q$ is pseudonormal.

The closure of $q(x)$ is the image of the closure of $x$, since open
neighbourhoods correspond under $q$. It is therefore compact. Being
T₀, it [contains a closed point](compact-t0-nonempty-implies-has-closed-point.md),
which is also closed in $Q$. Choose one such point $r(z)$ for each
$z\in Q$, taking it in the closure of $z$. This fixes $Y$.

Distinct points of $Y$ have disjoint open neighbourhoods by
pseudonormality. For any open $U$ containing $r(z)$, separate
$\{r(z)\}$ from $Q\setminus U$ to get an open neighbourhood $V$ of
$r(z)$ with $\overline V\subseteq U$. Then $z\in V$ and
$r(V)\subseteq\overline V$. This proves continuity of $r$.

The inclusion of $Y$ is a homotopy inverse. Keep each $z$ fixed until
the final instant, then send it to $r(z)$. For open $U\subseteq Q$ the
inverse image is
$$
(U\times[0,1))\cup(r^{-1}(U\cap Y)\times[0,1]),
$$
which is open since $r$ is continuous and $r^{-1}(U\cap Y)\subseteq U$.
Thus $Y$ is homotopy equivalent to $Q$ and hence
[to $X$](kolmogorov-quotient-homotopy-equivalence.md). $\blacksquare$
