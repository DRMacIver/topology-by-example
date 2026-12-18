---
name: "Rigid Baire Miller biconnected set"
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.RigidBaireMillerSet.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.RigidBaireMillerSet.nontrivial required_pos_ch
lean:
  type: TopologyByExample.RigidBaireMillerSet.Space
  module: TopologyByExample.Spaces.RigidBaireMillerSet
forms:
  subject: the rigid Baire Miller biconnected set
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md).

*The continuum $K$.* Embed the [bucket-handle continuum](../bucket-handle/index.md) as a compact
planar continuum $K \subseteq \mathbb{R}^2$ whose points with second coordinate in $[-1, 1]$ form
the vertical Cantor strip $C \times [-1, 1]$, where $C \subseteq [0, 1]$ is the middle-thirds Cantor
set. Outside the strip, $K$ consists of concentric polygonal arches above $y = 1$ centred at
$x = 1/2$, and of polygonal arches below $y = -1$ in the disjoint intervals
$[\frac{2}{3} \cdot 3^{-n}, 3^{-n}]$ together with a vertical segment at $x = 0$. The continuum $K$
is [indecomposable](../bucket-handle/results/indecomposable.md): it is not the union of two proper
subcontinua. The *composant* $\kappa(x)$ of a point $x \in K$ is the union of all proper
subcontinua of $K$ containing $x$ (see [composants of continua are dense](../../theorems/composants-dense.md)).
Since [intersecting composants of an indecomposable continuum coincide](../../theorems/indecomposable-composants-disjoint.md),
and $y \in \kappa(y)$, every $y \in \kappa(x)$ satisfies $\kappa(y) = \kappa(x)$.

*Countable data.* Fix a countable dense subset $D \subseteq K$.

- A *good separator* is a closed connected set $B \subseteq \mathbb{R}^2$ disjoint from $D$ such
  that $B \cap K$ separates $K$: $K \setminus B$ is the union of two disjoint nonempty open subsets
  of $K$.
- A *good trace* is a set $\delta \subseteq D$ for which there are $x \in C$ and reals $l < x < r$
  and $-1 \le c < d \le 1$ such that every point of $K \cap ((l, r) \times (c, d))$ lies in the
  closure $\overline{\delta}$ of $\delta$ in $K$.
- A *Baire target* is a pair $(O, (W_n)_{n \in \mathbb{N}})$ of a nonempty open set $O \subseteq K$
  and a sequence of dense open sets $W_n \subseteq K$.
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
  points of $K$ with second coordinate $1$.

Since $\mathbb{R}^2$ and $K$ are second countable, there are at most $\mathfrak{c}$ closed subsets
of the plane and at most $\mathfrak{c}$ open subsets of $K$; so there are at most $\mathfrak{c}$ good
separators and at most $\mathfrak{c}^{\aleph_0} = \mathfrak{c}$ Baire targets. There are at most
$2^{\aleph_0} = \mathfrak{c}$ good traces, and at most $|K|^{\aleph_0} = \mathfrak{c}^{\aleph_0} =
\mathfrak{c}$ maps $D \to K$. Each of these families is nonempty: a horizontal line at a height in
$(-1, 1)$ that is not the second coordinate of any point of $D$ is a good separator, $D$ is a good
trace, $(K, (K)_n)$ is a Baire target, and there are constant maps $D \to K$. Since
$\mathfrak{c} = \aleph_1$, there are enumerations, with repetitions allowed, $(B_\alpha)_{\alpha < \omega_1}$ of all good
separators, $(\delta_\alpha)_{\alpha < \omega_1}$ of all good traces,
$(O_\alpha, (W_{\alpha, n})_n)_{\alpha < \omega_1}$ of all Baire targets and
$(g_\alpha)_{\alpha < \omega_1}$ of all maps $D \to K$.

*Limits along $D$.* A map $g \colon D \to K$ has *limit* $y \in K$ at a point $z \in K$ if for every
neighbourhood $V$ of $y$ in $K$ there is a neighbourhood $U$ of $z$ in $K$ with
$g(U \cap D) \subseteq V$. Since $D$ is dense and $K$ is Hausdorff, there is at most one such $y$.

*The recursion.* By transfinite recursion on $\alpha < \omega_1$ choose points $p_\alpha$ and
$q_\alpha$ of $K$, a sequence $(z_{\alpha, n})_{n \in \mathbb{N}}$ of points of $K$, possibly a point
$b_\alpha$ of $K$ (the *excluded point* of the stage), and a local curve $J_\alpha$ for
$\delta_\alpha$. Write $P_\alpha = \{p_\alpha, q_\alpha\} \cup \{z_{\alpha, n} : n \in \mathbb{N}\}$
for the countable set of *points of stage $\alpha$*, and call the points of $P_\alpha$, together
with $b_\alpha$ if it is chosen, the *avoided points* of stage $\alpha$. The conditions are:

1. $p_\alpha \in B_\alpha \cap K$; in particular $p_\alpha \notin D$, since $B_\alpha$ is disjoint
   from $D$.
2. $q_\alpha \in O_\alpha \cap \bigcap_n W_{\alpha, n}$, $q_\alpha \notin D$, and
   $q_\alpha \notin \kappa(p_\alpha)$.
3. $z_{\alpha, n} \notin D$ for every $n$.
4. Every point of $P_\alpha$ lies outside $J_\beta$, and outside the composants of the avoided
   points of stage $\beta$, for every $\beta < \alpha$.
5. If $b_\alpha$ is chosen, then $b_\alpha \notin D$ and $b_\alpha$ is not a point of stage $\beta$
   for any $\beta \le \alpha$.
6. One of the following holds:
   - (i) $g_\alpha$ has no limit at $z_{\alpha, 0}$;
   - (ii) $b_\alpha$ is chosen, and it is the limit of $g_\alpha$ at $z_{\alpha, 0}$;
   - (S) there is a countable set $Q_\alpha \subseteq K$ such that at every point $z \in K$ that
     lies outside $D$, outside $J_\beta$ for every $\beta < \alpha$, and outside $\kappa(r)$ for
     every $r \in Q_\alpha$, the map $g_\alpha$ has a limit, which lies in $D \cup Q_\alpha$ or
     equals $z$.
7. $J_\alpha$ is disjoint from $D \setminus \delta_\alpha$ and from $P_\beta$ for every
   $\beta \le \alpha$.

The choices are possible. The set $D$, each local curve and each composant of the indecomposable
continuum $K$ are meagre in $K$, and at each stage only countably many earlier objects have to be
avoided. A Baire category argument on $C$ and on the composants of $K$ supplies $p_\alpha$. The
Baire category theorem in the compact space $K$ supplies $q_\alpha$, since
$O_\alpha \cap \bigcap_n W_{\alpha, n}$ is not meagre. For the sequence, let $A_\alpha$ be the
countable set of the avoided points of the stages $\beta < \alpha$ together with $p_\alpha$ and
$q_\alpha$, and let
$$F_\alpha = D \cup \bigcup_{\beta < \alpha} J_\beta \cup \bigcup_{r \in A_\alpha} \kappa(r),$$
a meagre set. If (S) holds with $Q_\alpha = A_\alpha$, take every $z_{\alpha, n}$ equal to one point
of $K \setminus F_\alpha$ and choose no excluded point. Otherwise some $z \in K \setminus F_\alpha$
is a point at which $g_\alpha$ has no limit, or at which its limit lies outside
$D \cup A_\alpha \cup \{z\}$; take every $z_{\alpha, n}$ equal to $z$, and in the second case take
that limit as $b_\alpha$, which then satisfies condition 5. Uniform approximation of continuous
graphs over a Cantor window, avoiding a countable set, supplies $J_\alpha$.

The *rigid Baire Miller biconnected set* is
$$R = D \cup \bigcup_{\alpha < \omega_1} P_\alpha,$$
with the subspace topology of $K$ (equivalently, of $\mathbb{R}^2$).

## Description

Under the [continuum hypothesis](../../axioms/ch.md), $R$ is a [metrizable](metrizable.md),
[second countable](second-countable.md), [Baire](baire.md), [biconnected](biconnected.md) subspace
of the plane that is [not completely metrizable](completely-metrizable.md), has
[no dispersion point](has-dispersion-point.md) and has a
[countable dispersion set](../../properties/has-countable-dispersion-set.md).
[Every continuous map from $R$ to itself is constant or the identity](results/continuous-self-maps.md):
the stage of the recursion that handles the restriction of such a map to $D$ either rules the map
out or shows that, off a countable set, each point is fixed or sent into a fixed countable set, and
a connectedness argument finishes the proof. So $R$ is [rigid](rigid.md) and
[admits no H-space structure](h-space.md).
