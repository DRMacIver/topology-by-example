---
name: 'A closed embedding into $\mathbb{R} \times \mathbb{R}^{\mathbb{Q}}$'
status: lean
lean: TopologyByExample.DiscreteRationalExtension.isClosedEmbedding_embedding
order: 1
---
## Statement

For $q \in \mathbb{Q}$ let $g_q : \mathbb{R} \to \mathbb{R}$ be given by $g_q(x) = 1/|x - q|$ for
$x \ne q$ and $g_q(q) = 0$. The map $\varphi : X \to \mathbb{R} \times \mathbb{R}^{\mathbb{Q}}$,
$\varphi(x) = (x, (g_q(x))_{q \in \mathbb{Q}})$, is a homeomorphism of $X$ onto a closed subset of
$\mathbb{R} \times \mathbb{R}^{\mathbb{Q}}$ (with the Euclidean topology on $\mathbb{R}$ and the
product topology).

## Proof

*$\varphi$ is continuous.* Its first coordinate is the identity map to the Euclidean line, which is
continuous since every Euclidean open set is open in $X$. Fix $q \in \mathbb{Q}$. The function $g_q$
is continuous at $q$ as a function on $X$, since $q$ is isolated in $X$. At a point $x \ne q$ it
agrees near $x$ with $y \mapsto 1/|y - q|$, which is continuous at $x$ for the Euclidean topology,
hence for the finer topology of $X$.

*$\varphi$ is injective*, as its first coordinate is.

*The topology of $X$ is the one induced by $\varphi$.* Since $\varphi$ is continuous, every set
$\varphi^{-1}(W)$ with $W$ open is open in $X$. Conversely, it suffices to show that each basic
neighbourhood of each point of $X$ contains such a set containing the point. At an irrational $x$,
a basic neighbourhood $(x - \varepsilon, x + \varepsilon)$ is $\varphi^{-1}(W)$ for
$W = (x - \varepsilon, x + \varepsilon) \times \mathbb{R}^{\mathbb{Q}}$. At a rational $q$, let
$W$ be the open set of points $(r, t)$ with $|r - q| < 1$ and $t_q < 1$. It contains $\varphi(q)$,
since $g_q(q) = 0$. If $x \ne q$ and $|x - q| < 1$, then $g_q(x) = 1/|x - q| > 1$, so
$\varphi^{-1}(W) = \{q\}$.

*The image is closed.* The image of $\varphi$ is the set of $(r, t)$ with $t_q = g_q(r)$ for every
$q$, since $(r, t) = \varphi(r)$ for such a point. It is the intersection over $q \in \mathbb{Q}$ of
the preimages of the graphs $G_q = \{(r, s) : s = g_q(r)\} \subseteq \mathbb{R}^2$ under the
continuous maps $(r, t) \mapsto (r, t_q)$. Each graph is closed: for $r \ne q$, $s = g_q(r)$ if and
only if $s |r - q| = 1$, and for $r = q$ the only point of $G_q$ is $(q, 0)$, which does not
satisfy $s |r - q| = 1$, so
$$G_q = \{(r, s) : s |r - q| = 1\} \cup \{(q, 0)\},$$
the union of the zero set of a continuous function and a point. $\blacksquare$
