---
name: "σ-connected Miller biconnected set"
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.SigmaConnectedMillerSet.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.SigmaConnectedMillerSet.nontrivial required_pos_ch
lean:
  type: TopologyByExample.SigmaConnectedMillerSet.Space
  module: TopologyByExample.Spaces.SigmaConnectedMillerSet
references:
  - {source: miller-1937-biconnected, locator: "Theorem 8, p. 128", note: "the biconnected set whose construction is modified here"}
forms:
  subject: the σ-connected Miller biconnected set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).

*The continuum $K$.* Let $C \subseteq [0, 1]$ be the middle-thirds Cantor set. For $n \in \mathbb{N}$
let $C_n = C \cap [\frac{2}{3} \cdot 3^{-n}, 3^{-n}]$, the points of $C$ whose ternary expansion in
the digits $0$ and $2$ begins with exactly $n$ zeros, and let $c_n = \frac{5}{6} \cdot 3^{-n}$ be the
midpoint of $[\frac{2}{3} \cdot 3^{-n}, 3^{-n}]$. Then $C$ is the disjoint union of $\{0\}$ and the
sets $C_n$, and each $C_n$ is open and closed in $C$, since it is closed and equals
$C \cap (3^{-n-1}, 2 \cdot 3^{-n})$. Define $c \colon C \to \mathbb{R}$ by $c(x) = c_n$ for
$x \in C_n$ and $c(0) = 0$. It is continuous: it is constant on each $C_n$, and it is continuous at
$0$ because $|c(x)| \le 3^{-n}$ on $C_n$ and $C_n \subseteq [\frac{2}{3} \cdot 3^{-n}, 3^{-n}]$.
For $x \in C$ put
$$a^+(x) = \left(\tfrac{1}{2},\ 2 + \left|x - \tfrac{1}{2}\right|\right), \qquad
a^-(x) = \bigl(c(x),\ -2 - |x - c(x)|\bigr),$$
and let $L_x$ be the polygonal arc made of the segment from $a^-(x)$ to $(x, -1)$, the *column*
$\{x\} \times [-1, 1]$, and the segment from $(x, 1)$ to $a^+(x)$. Let
$\Phi \colon C \times [0, 1] \to \mathbb{R}^2$ traverse $L_x$ from $a^-(x)$ to $a^+(x)$, affinely
on each of $[0, \frac{1}{4}]$, $[\frac{1}{4}, \frac{3}{4}]$ and $[\frac{3}{4}, 1]$, covering the
three pieces in turn; $\Phi$ is continuous because $c$ is. Put
$$K = \bigcup_{x \in C} L_x = \Phi(C \times [0, 1]).$$
The two slanted segments of $L_x$ lie in $|y| \ge 1$, so $L_x$ meets $\mathbb{R} \times (-1, 1)$
exactly in $\{x\} \times (-1, 1)$, and $K \cap (\mathbb{R} \times [-1, 1]) = C \times [-1, 1]$. Above
the strip, $L_x$ and $L_{1 - x}$ form an arch with apex $a^+(x)$; below it, $L_x$ and
$L_{2c(x) - x}$ form an arch with apex $a^-(x)$ when $x \ne 0$, and $L_0$ ends in the vertical
segment from $(0, -1)$ to $(0, -2)$. The set $K$ is a copy of the
[bucket-handle continuum](../bucket-handle/index.md) in the plane, so it is compact, metrizable
and [indecomposable](../bucket-handle/results/indecomposable.md): it is not the union of two
proper subcontinua.

The *composant* $\kappa(x)$ of a point $x \in K$ is the union of all proper subcontinua of $K$
containing $x$. If $y \in \kappa(x)$, then $\kappa(y) = \kappa(x)$. Indeed, let $P$ be a proper
subcontinuum containing $x$ and $y$; if $P'$ is a proper subcontinuum containing $x$ or $y$, then
$P \cup P'$ is a subcontinuum containing $x$, $y$ and all of $P'$, and it is proper because $K$ is
indecomposable. Consequently a proper subcontinuum of $K$ that meets a composant lies in it. Each
$L_x$ is a proper subcontinuum, since it meets $C \times (-1, 1)$ in one column only.

*Countable data.* Fix a countable dense subset $D \subseteq K$.

- A *good separator* is a closed connected set $B \subseteq \mathbb{R}^2$ disjoint from $D$ such
  that $B \cap K$ separates $K$: $K \setminus B$ is the union of two disjoint nonempty open subsets
  of $K$.
- A *good trace* is a set $\delta \subseteq D$ for which there are $x \in C$ and reals $l < x < r$
  and $-1 \le c' < d' \le 1$ such that every point of $K \cap ((l, r) \times (c', d'))$ lies in
  the closure $\overline{\delta}$ of $\delta$ in $K$.
- A *local curve* for a set $\delta \subseteq D$ is a simple closed curve $J \subseteq \mathbb{R}^2$
  formed by the graphs of two continuous functions $f < g$ on a closed interval $[a, b]$ with
  $a, b \notin C$ and $C \cap [a, b] \ne \emptyset$, closed by the vertical segments at $x = a$ and
  $x = b$, with $J \subseteq \mathbb{R} \times (-1, 1)$, such that the sets
  $\{x \in C \cap [a, b] : (x, f(x)) \in \delta\}$ and $\{x \in C \cap [a, b] : (x, g(x)) \in \delta\}$
  are dense in $C \cap [a, b]$. Every local curve $J$ separates $K$. The closed region bounded by $J$
  is $\{(x, y) : a \le x \le b,\ f(x) \le y \le g(x)\}$, so $K \setminus J$ is the union of the
  disjoint sets $K \cap \{(x, y) : a < x < b,\ f(x) < y < g(x)\}$ and $K$ minus the closed region,
  both open in $K$. The first contains the point $(x, (f(x) + g(x))/2)$ for any
  $x \in C \cap [a, b]$, which lies in $C \times (-1, 1) \subseteq K$, and the second contains the
  points of $K$ with second coordinate $1$. A local curve meets each column
  $\{x\} \times [-1, 1]$, $x \in C$, in at most two points, because $a, b \notin C$.

Since $\mathbb{R}^2$ and $K$ are second countable, there are at most $\mathfrak{c}$ closed subsets
of the plane and at most $\mathfrak{c}$ closed subsets of $K$. So there are at most $\mathfrak{c}$
good separators, at most $2^{\aleph_0} = \mathfrak{c}$ good traces, and at most
$\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ sequences $(G_n)_{n \in \mathbb{N}}$ of closed subsets of
$K$. Each of these families is nonempty: a horizontal line at a height in $(-1, 1)$ that is not
the second coordinate of any point of $D$ is a good separator, $D$ is a good trace, and the
constant sequence $(\emptyset)_{n \in \mathbb{N}}$ is a sequence of closed sets. Since
$\mathfrak{c} = \aleph_1$, there are enumerations,
with repetitions allowed, $(B_\alpha)_{\alpha < \omega_1}$ of all good separators,
$(\delta_\alpha)_{\alpha < \omega_1}$ of all good traces and
$((G_{\alpha, n})_{n \in \mathbb{N}})_{\alpha < \omega_1}$ of all sequences of closed subsets of $K$.

*The recursion.* By transfinite recursion on $\alpha < \omega_1$ choose a point $p_\alpha$ of $K$,
possibly a point $z_\alpha$ of $K$ (the *extra point* of the stage), and a local curve $J_\alpha$ for
$\delta_\alpha$, as follows. Let $A_\alpha$ be the countable set consisting of the points $p_\beta$
and the extra points $z_\beta$ of the stages $\beta < \alpha$, together with $p_\alpha$ once it is
chosen. Call a point $z \in K$ *free* at stage $\alpha$ if $z \notin D$, $z$ lies on no curve
$J_\beta$ with $\beta < \alpha$, and $z$ lies in no composant $\kappa(r)$ with $r \in A_\alpha$.

1. $p_\alpha \in B_\alpha \cap K$, and $p_\alpha$ lies outside $J_\beta$ for every $\beta < \alpha$
   and outside the composants of the points of $A_\alpha \setminus \{p_\alpha\}$. In particular
   $p_\alpha \notin D$, since $B_\alpha$ is disjoint from $D$.
2. If some free point lies in none of the sets $G_{\alpha, n}$, $n \in \mathbb{N}$, or in at least
   two of them, let $z_\alpha$ be such a point. Otherwise no extra point is chosen at stage
   $\alpha$.
3. $J_\alpha$ is disjoint from $D \setminus \delta_\alpha$, from $p_\alpha$ and $z_\alpha$, and from
   the points of $A_\alpha$.

The choices are possible. The set $D$, each local curve and each composant of the indecomposable
continuum $K$ are meagre in $K$, and at each stage only countably many earlier objects have to be
avoided; a Baire category argument on $C$ and on the composants of $K$ supplies $p_\alpha$. Step 2
needs no argument. Uniform approximation of continuous graphs over a Cantor window, avoiding a
countable set, supplies $J_\alpha$.

The *σ-connected Miller biconnected set* is
$$M = D \cup \{p_\alpha : \alpha < \omega_1\} \cup \{z_\alpha : \alpha < \omega_1,\ z_\alpha \text{ chosen}\},$$
with the subspace topology of $K$ (equivalently, of $\mathbb{R}^2$).

Every point of $M \setminus D$ was chosen at some stage $\alpha$, and then lies outside the curves
$J_\beta$ for $\beta < \alpha$ and outside the composants of all points chosen at earlier stages;
an extra point $z_\alpha$ also lies outside $\kappa(p_\alpha)$. The curves chosen at stage $\alpha$
and later avoid every point chosen at stage $\alpha$.

## Description

Under the continuum hypothesis, $M$ is a [metrizable](metrizable.md),
[second countable](second-countable.md), [biconnected](biconnected.md) subspace of the plane that
is [not completely metrizable](completely-metrizable.md), has
[no dispersion point](has-dispersion-point.md) and has a
[countable dispersion set](../../properties/has-countable-dispersion-set.md). It is moreover
[σ-connected](sigma-connected.md): it is not the union of countably many, and at least two,
pairwise disjoint nonempty closed sets. The extra points serve only this last property: the stage
that handles a sequence $(G_n)$ of closed sets either adds to $M$ a point lying in none or in at
least two of the sets $G_n$, so that the sets $G_n \cap M$ do not partition $M$, or finds that the
sets $G_n$ partition a large set $Y \supseteq M$. In the second case a Baire category argument along
the arcs $L_x$, with Sierpiński's theorem on countable partitions of continua, shows that $Y$ lies in
one of the sets $G_n$.
