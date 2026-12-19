---
name: "Rigid marked dispersion tree over the two-coordinate section of the Rubin–Schori–Walsh–Pol space"
aliases: []
construction: base
lean:
  type: "TopologyByExample.MarkerCut.MarkerRigidCut"
  module: TopologyByExample.Spaces.MarkerCut
---
## Definition

Let $Z = R_2$ be the [two-coordinate section](../rsw-two-coordinate-section/index.md) of the Rubin–Schori–Walsh–Pol space: the points at level zero whose coordinates $x_i$ vanish for all $i \ge 2$. It is [completely metrizable](../rsw-two-coordinate-section/completely-metrizable.md), [separable](../rsw-two-coordinate-section/separable.md), [totally separated](../rsw-two-coordinate-section/totally-separated.md) and, having [dimension greater than one](../rsw-two-coordinate-section/dim-at-most-one.md), infinite.

Finite products of normed spaces carry the maximum norm throughout. For a point $x$ of a normed space $B$ put
$$h(x) = \frac{1}{1 + \lVert x \rVert}, \qquad F(x) = \bigl(h(x)^2 x,\ h(x)\bigr) \in B \times \mathbb{R}.$$
Then $\lVert F(x) \rVert = h(x)$, and $F$ is a homeomorphism of $B$ onto its image, with inverse $(u, t) \mapsto t^{-2} u$.

*The pieces.* Let $\ell^2 = \ell^2(\mathbb{N}, \mathbb{R})$, and let $E \subseteq \ell^2$ be [complete Erdős space in its dyadic presentation](../complete-erdos-space/index.md), the points with every coordinate in $\{0\} \cup \{2^{-k} : k \in \mathbb{N}\}$. Fix $m \ge 2$. For $n \in \mathbb{N}$ let $\lambda_n$ be one more than the remainder of $n$ on division by $m - 1$, and define $\Phi_n \colon E \to (\ell^2 \times \mathbb{R}) \times \mathbb{R} \times \mathbb{R}$ by
$$\Phi_n(x) = m^{-2} \Bigl(F(x) - F(0),\ \lambda_n \bigl(1 - h(x)\bigr),\ \frac{1}{n + 1}\Bigr).$$
For $1 \le j \le m - 1$ let $e_j = m^{-2} \bigl(-F(0), j, 0\bigr)$. The *bridge* $B_m$ consists of the origin, the points $e_1, \dots, e_{m-1}$, and the *floors* $\Phi_n(E)$, $n \in \mathbb{N}$. The *piece* of size $m$ is
$$P_m = (E \times \{0\}) \cup (\{0\} \times B_m) \subseteq \ell^2 \times \bigl((\ell^2 \times \mathbb{R}) \times \mathbb{R} \times \mathbb{R}\bigr),$$
a copy of $E$ and a copy of the bridge joined at the origin. Its *marker* $R_m$ consists of the origin and the points $(0, e_1), \dots, (0, e_{m-1})$: these are $m$ points, each of norm less than $1/m$.

The piece $P_m$ is separable and has no isolated points: $E$ is separable and has no isolated points (changing a late coordinate of a point of $E$ gives a different point of $E$ nearby), each floor is a copy of $E$, and each $e_j$ is a limit of points $\Phi_n(x)$ with $\lambda_n = j$, $n \to \infty$ and $\lVert x \rVert \to \infty$.

*The tree.* Fix a homeomorphism $\iota$ of $Z$ onto a $G_\delta$ subset of the open unit ball of $\ell^\infty = \ell^\infty(\mathbb{N}, \mathbb{R})$; every separable completely metrizable space has one. The *nodes* are the finite sequences of natural numbers. The empty sequence $\varnothing$ is the root, and $\mu k$ is the sequence $\mu$ followed by $k$. Fix an injective map $\mu \mapsto m(\mu)$ from the nodes other than the root into $\{2, 3, \dots\}$. Let $V$ be the product of $\ell^\infty$ with the space $\ell^2 \times ((\ell^2 \times \mathbb{R}) \times \mathbb{R} \times \mathbb{R})$ containing the pieces, and define $Q_\mu \subseteq V$ by
$$Q_\varnothing = \iota(Z) \times \{0\}, \qquad Q_\mu = \{0\} \times P_{m(\mu)} \quad (\mu \ne \varnothing).$$
Put $R_\varnothing = \varnothing$ and $R_\mu = \{0\} \times R_{m(\mu)}$ for $\mu \ne \varnothing$. For each node $\mu$ choose distinct *attachment points* $a_\mu(k) \in Q_\mu$, $k \in \mathbb{N}$, as follows. At the root the points $a_\varnothing(k)$ are dense in $Q_\varnothing$. If $\mu \ne \varnothing$, then $a_\mu(k) \notin R_\mu$, and for every $K$ the points $a_\mu(k)$ with $k \ge K$ are dense in $Q_\mu$; this is possible since $Q_\mu$ is separable without isolated points and $R_\mu$ is finite.

The *railway tree* $W$ consists of the families $x = (x_\mu)$, indexed by the nodes, with $x_\mu \in V$ and $\sum_\mu \lVert x_\mu \rVert < \infty$, such that
1. $x_\mu \in Q_\mu$ for every node $\mu$;
2. if $x_{\mu k} \ne 0$, then $x_\mu = a_\mu(k)$.

It carries the metric of the $\ell^1$ norm $\lVert x \rVert = \sum_\mu \lVert x_\mu \rVert$. A point $x \in W$ *passes* the node $\mu$ if $x_\nu = a_\nu(k)$ whenever the sequence $\nu k$ is an initial segment of $\mu$. For $q \in Q_\mu$ let $v_\mu(q) \in W$ have coordinate $q$ at $\mu$, coordinate $a_\nu(k)$ at $\nu$ whenever $\nu k$ is an initial segment of $\mu$, and coordinate $0$ elsewhere. Then $v_\mu$ is an isometric embedding of $Q_\mu$ into $W$, and $v_{\mu k}(0) = v_\mu(a_\mu(k))$.

*The space.* Apply $F$ to $W$, a subset of the $\ell^1$ space, and let
$$X = F(W) \cup \{p\}, \qquad p = (0, 0),$$
with the metric inherited from the product of the $\ell^1$ space with $\mathbb{R}$. The map $F$ is a homeomorphism of $W$ onto $X \setminus \{p\}$. Since $F(x)$ has distance $h(x)$ from $p$, the points $F(x_n)$ converge to the *point at infinity* $p$ exactly when $\lVert x_n \rVert \to \infty$.

The map $z \mapsto F(v_\varnothing(\iota(z), 0))$ embeds $Z$ as a closed subspace of $X$: the points $v_\varnothing(q)$, $q \in Q_\varnothing$, form a closed subset of $W$ whose points have norm less than $1$.

Everything proved about $X$ on the following pages holds for every choice of $\iota$, of the injective map $\mu \mapsto m(\mu)$ and of the attachment points with the properties stated above.

## Description

The space is [completely metrizable](completely-metrizable.md) and [separable](separable.md). The point $p$ is a [dispersion point](has-dispersion-point.md), so the space is [biconnected](biconnected.md). It is [rigid](rigid.md), has the [fixed-point property](fixed-point-property.md) and is [not countable dense homogeneous](countable-dense-homogeneous.md). It is [finite-dimensional](finite-dimensional.md), but its [dimension is greater than one](dim-at-most-one.md).
