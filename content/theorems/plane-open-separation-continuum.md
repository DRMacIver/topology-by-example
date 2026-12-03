---
name: A continuum outside two disjoint plane opens
kind: general
status: lean
lean: TopologyByExample.PlaneRectangle.exists_compact_connected_outside
---
## Statement

For any two disjoint nonempty open subsets $U$ and $V$ of $\mathbb{R}^2$, there
is a compact connected subset $K \subseteq \mathbb{R}^2 \setminus (U \cup V)$
with at least two points.

## Proof

Because $U$ and $V$ are disjoint and nonempty, their closed complements
$\mathbb{R}^2 \setminus U$ and $\mathbb{R}^2 \setminus V$ are both nonempty.
Define a continuous function $F : \mathbb{R}^2 \to \mathbb{R}$ by
$$
F(z) = d(z, \mathbb{R}^2 \setminus U) - d(z, \mathbb{R}^2 \setminus V).
$$
Then $F > 0$ on $U$, $F < 0$ on $V$, and $F(z) = 0$ if and only if
$z \notin U \cup V$.

Choose points $a \in V$ and $b \in U$ (identifying $\mathbb{R}^2$ with
$\mathbb{C}$); then $a \ne b$. For $\delta > 0$, the affine map
$p_\delta : I^2 \to \mathbb{C}$ given by
$p_\delta(s, t) = a + (b - a)(s + i\delta t)$ is a continuous injection. Since
$p_0(0, t) = a \in V$ and $p_0(1, t) = b \in U$ for all $t \in I$, compactness
of $I$ yields $\delta > 0$ small enough that $p = p_\delta$ maps $\{0\} \times I$
into $V$ and $\{1\} \times I$ into $U$. The pullback $f = F \circ p : I^2 \to \mathbb{R}$
is continuous, with $f(0, t) < 0$ on the left edge and $f(1, t) > 0$ on the
right edge.

Let $Z = \{z \in I^2 : f(z) = 0\}$. We show that $Z$ is not totally
disconnected. Suppose for contradiction that $Z$ is totally disconnected. As a
closed subset of $I^2$, $Z$ is compact, Hausdorff, and totally disconnected,
hence [zero-dimensional](t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional.md).
Its closed intersections with the bottom edge $B = I \times \{0\}$ and top edge
$T = I \times \{1\}$ are disjoint, so compactness and zero-dimensionality of $Z$
yield a partition of $Z$ into disjoint closed sets $Z_0, Z_1$ with
$Z \cap B \subseteq Z_0$ and $Z \cap T \subseteq Z_1$. Then $B \cup Z_0$ and
$T \cup Z_1$ are disjoint closed subsets of the normal space $I^2$, so
[Urysohn's lemma](urysohns-lemma.md) gives a continuous function
$g : I^2 \to [-1, 1]$ equal to $-1$ on $B \cup Z_0$ and $1$ on $T \cup Z_1$.
In particular, $g < 0$ on $B$, $g > 0$ on $T$, and $g$ never vanishes on $Z$.

The complex-valued function $h = f + ig : I^2 \to \mathbb{C}$ therefore never
vanishes on $I^2$. Because $I^2$ is simply connected, $h$ has a continuous
square root $r = u + iv : I^2 \to \mathbb{C}$ satisfying $r^2 = h$, so
$u^2 - v^2 = f$ and $2uv = g$.

On the bottom edge $B$, $2uv = g < 0$, so
$v \ne 0$; on the left edge $\{0\} \times I$, $u^2 - v^2 = f < 0$, so
$v^2 > u^2 \ge 0$ and again $v \ne 0$. Since these two edges are connected and
meet at $(0, 0)$, $v$ has the same sign at $(1, 0)$ and $(0, 1)$. Similarly, on
the top edge $T$ we have $2uv = g > 0$ so $u \ne 0$, and on the right edge
$\{1\} \times I$ we have $u^2 - v^2 = f > 0$ so $u \ne 0$; since these two edges
meet at $(1, 1)$, $u$ has the same sign at $(1, 0)$ and $(0, 1)$. Consequently
$g = 2uv$ has the same sign at $(1, 0)$ and $(0, 1)$, contradicting
$g(1, 0) < 0 < g(0, 1)$.

Hence $Z$ contains a connected subset $C$ with at least two points. Its closure
$\overline{C}$ in $I^2$ is compact, connected, contained in $Z$ (as $Z$ is
closed), and has at least two points. Since $p$ is continuous and injective,
$K = p(\overline{C})$ is a compact connected subset of
$\mathbb{R}^2 \setminus (U \cup V)$ with at least two points. $\blacksquare$
