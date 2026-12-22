---
name: A Hausdorff path contains an arc between its endpoints
kind: general
concerns: {properties: [t2, path-connected, injectively-path-connected]}
status: lean
lean: TopologyByExample.PathLoopErasure.path_contains_injective
---
## Statement

Let $p : I \to X$ be a continuous path in a [Hausdorff](../properties/t2.md)
space with $p(0) \ne p(1)$. There is an injective continuous path from $p(0)$
to $p(1)$ whose image is contained in $p(I)$.

## Proof

Call a closed subset $K \subseteq I$ *admissible* if $0, 1 \in K$ and
$p(a) = p(b)$ whenever $a, b \in K$, $a < b$, and $K \cap (a, b) = \emptyset$
(we call $(a, b)$ a *gap* of $K$). The whole interval $I$ is admissible.

*There is a minimal admissible set.* Let $\mathcal{C}$ be a nonempty chain of
admissible sets ordered by inclusion, and put $K = \bigcap \mathcal{C}$. Then
$K$ is closed and contains $0$ and $1$. Suppose $a, b \in K$ bound a gap of
$K$. If $p(a) \ne p(b)$, choose disjoint open neighbourhoods $U$ of $p(a)$ and
$V$ of $p(b)$. Continuity of $p$ provides $a < c < d < b$ such that
$p([a, c]) \subseteq U$ and $p([d, b]) \subseteq V$. Since
$K \cap [c, d] = \emptyset$, the open sets $I \setminus M$ ($M \in \mathcal{C}$)
cover the compact interval $[c, d]$; because $\mathcal{C}$ is a chain, a single
member $M \in \mathcal{C}$ is disjoint from $[c, d]$. The nonempty closed sets
$M \cap [a, c]$ and $M \cap [d, b]$ have a greatest point $a'$ and a least
point $b'$ respectively, which bound a gap of $M$. Admissibility of $M$ gives
$p(a') = p(b') \in U \cap V$, a contradiction. Thus $K$ is admissible, and
Zorn's lemma supplies a minimal admissible set $K$.

If $a, b \in K$ satisfy $a < b$ and $p(a) = p(b)$, deleting $K \cap (a, b)$
preserves admissibility, because the newly formed gap $(a, b)$ satisfies
$p(a) = p(b)$. Minimality of $K$ therefore forces $K \cap (a, b) = \emptyset$.

*Extend constantly across gaps.* For each $t \in I$, compactness of $K$
supplies $a = \max(K \cap [0, t])$ and $b = \min(K \cap [t, 1])$. Either
$t \in K$ (so $a = t = b$) or $a < t < b$ with $K \cap (a, b) = \emptyset$
(so $p(a) = p(b)$). Setting $q(t) = p(a)$ therefore defines a map $q : I \to X$
that agrees with $p$ on $K$, is constant across every gap of $K$, retains both
endpoints, and satisfies $q(I) = p(K) \subseteq p(I)$.

To check continuity of $q$, consider the set $T$ of triples
$(a, b, t) \in K \times K \times I$ with $a \le t \le b$ and
$K \cap (a, b) = \emptyset$. The last condition says that for every $s \in K$,
either $s \le a$ or $b \le s$, so $T$ is a closed (hence compact) subset of
$I^3$. The projection $(a, b, t) \mapsto t$ is a continuous surjection from the
compact space $T$ onto the Hausdorff space $I$, hence a quotient map. The
continuous map $(a, b, t) \mapsto p(a)$ is constant on its fibres and therefore
descends to the continuous map $q$.

Moreover, $q$ has interval fibres. Suppose $q(s) = q(t)$ and $s \le r \le t$.
Let $a_s = \max(K \cap [0, s])$ and $a_t = \max(K \cap [0, t])$; then
$a_s \le a_t$ and $p(a_s) = q(s) = q(t) = p(a_t)$. By minimality of $K$, either
$a_s = a_t$ or $K \cap (a_s, a_t) = \emptyset$; in either case $q$ takes the
constant value $p(a_s)$ on $[a_s, \min(K \cap [t, 1])]$, which contains $r$, so
$q(r) = q(s)$.

*Assign a real parameter.* Put $Y = q(I)$. As a continuous image of the compact
second-countable space $I$ in a Hausdorff space, $Y$ is compact and Hausdorff,
and second countable: fixing a countable base of $I$ and letting $V$ range over
finite unions of its members, the sets $Y \setminus q(I \setminus V)$ form a
countable base of $Y$ (since $q$ is closed and its fibres are compact). Since
compact Hausdorff spaces are regular, $Y$ is
[metrizable](regular-t2-second-countable-implies-metrizable.md).

Because $Y$ is compact and metrizable, the space of continuous maps $Y \to I$
with the uniform metric is separable; choose a countable dense sequence
$(f_n)_{n \in \mathbb{N}}$ in it, and put
$$
R_n(t) = \max_{0 \le u \le t} f_n(q(u)), \qquad
h(t) = \sum_{n=0}^{\infty} 2^{-n} R_n(t).
$$
Each $R_n(t) = \max_{u \in I} f_n(q(\min(u, t)))$ is continuous and
nondecreasing. The series converges uniformly, so $h : I \to \mathbb{R}$ is
continuous and nondecreasing. Because $q$ has interval fibres, whenever
$s < t$ and $q(s) = q(t)$, the map $q$ is constant on $[s, t]$, so every $R_n$,
and hence $h$, is constant on each fibre of $q$.

Conversely, suppose $s < t$ and $q(s) \ne q(t)$. By the interval-fibre
property, $q(t) \notin q([0, s])$. Since $Y$ is compact Hausdorff (hence
normal), [Urysohn's lemma](urysohns-lemma.md) gives a continuous function
$f : Y \to I$ vanishing on the compact set $q([0, s])$ and taking the value $1$
at $q(t)$. Choose $n$ with $|f_n(y) - f(y)| < 1/4$ for all $y \in Y$. Then
$R_n(s) < 1/4$ and $R_n(t) > 3/4$. Since all other $R_m$ are nondecreasing and
all weights $2^{-m}$ are positive, $h(s) < h(t)$. Thus $h$ and $q$ have the
exact same fibres.

*Reparametrise.* As a continuous surjection from the compact space $I$ onto the
Hausdorff subspace $h(I) = [h(0), h(1)]$, the map $h$ is a quotient map. Since
$q$ is constant on the fibres of $h$, it factors through a continuous map
$k : [h(0), h(1)] \to Y$, which is injective because $h$ and $q$ have the same
fibres. Since $q(0) \ne q(1)$, we have $h(0) < h(1)$. Composing $k$ with the
increasing affine bijection $I \to [h(0), h(1)]$ produces an injective
continuous path from $p(0)$ to $p(1)$ with image $Y \subseteq p(I)$.
$\blacksquare$
