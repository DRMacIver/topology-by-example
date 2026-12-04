---
value: true
status: lean
lean: TopologyByExample.DeletedCorkscrewBernsteinSpace.functionallyHausdorffSpace
---
## Proof

We show that any two distinct points $a, b \in B(X)$ are separated by a continuous real-valued
function $f : B(X) \to \mathbb{R}$, using the equivalent real-valued form of
[functional Hausdorffness](../../properties/functionally-hausdorff.md).

First, define the continuous weight $\theta : A \to [0, 1]$ by
$$
\theta(w) = \min\Bigl(1,\ \max\Bigl(0,\ \frac{d(w, p_0) - d_0 / 4}{d_0 / 4}\Bigr)\Bigr).
$$
Then $\theta(w) = 0$ whenever $d(w, p_0) \le d_0 / 4$, and $\theta(w) = 1$ whenever
$d(w, p_1) \le d_0 / 4$ (by the triangle inequality $d(w, p_0) \ge d_0 - d(w, p_1) \ge 3d_0 / 4$).
Given any continuous function $g : X \to \mathbb{R}$, extend it to $\tilde{g} : B(X) \to \mathbb{R}$
by $\tilde{g}(v(x)) = g(x)$ and
$\tilde{g}(e(u, w; s)) = (1 - \theta(s)) g(u) + \theta(s) g(w)$. For any open set
$W \subseteq \mathbb{R}$, $\tilde{g}^{-1}(W)$ satisfies conditions (1)–(4): its vertex trace is
$g^{-1}(W)$, its trace on each edge is open by continuity of $\theta$, condition (3) holds with
collar radius $d_0 / 4$, and at each vertex $v(x)$ with $g(x) \in W$, choosing $\delta > 0$ with
$(g(x) - \delta, g(x) + \delta) \subseteq W$ gives an open neighbourhood
$U = g^{-1}((g(x) - \delta, g(x) + \delta))$ of $x$ whose internal edges map into the convex set
$(g(x) - \delta, g(x) + \delta) \subseteq W$. Thus $\tilde{g}$ is continuous.

Second, for any edge $(u, w) \in E(X)$, any $s \in A^\circ$, and any $r > 0$ with
$r < \min(d(s, p_0), d(s, p_1))$, define the edge bump $b_{u,w,s,r} : B(X) \to \mathbb{R}$ by
$b_{u,w,s,r}(e(u, w; t)) = \max(0, r - d(t, s))$ and $b_{u,w,s,r}(z) = 0$ elsewhere. It is
continuous: on $(u, w)$ it vanishes on the collars $d(t, p_0) < d(s, p_0) - r$ and
$d(t, p_1) < d(s, p_1) - r$ by the triangle inequality, and because $X$ is T₁, every vertex has an
open neighbourhood in $X$ avoiding at least one of $u, w$ and hence containing no internal edge
equal to $(u, w)$.

Now let $a, b \in B(X)$ be distinct.

*Case 1: $a = v(x)$ and $b = v(y)$ with $x \ne y$.* Because the
[deleted Tychonoff corkscrew is totally separated](../deleted-tychonoff-corkscrew/totally-separated.md),
it is functionally Hausdorff (since
[totally separated spaces are functionally Hausdorff](../../theorems/totally-separated-implies-functionally-hausdorff.md)),
so there exists a continuous function $g : X \to \mathbb{R}$ with $g(x) \ne g(y)$. Its extension
$\tilde{g} : B(X) \to \mathbb{R}$ satisfies $\tilde{g}(v(x)) = g(x) \ne g(y) = \tilde{g}(v(y))$.

*Case 2: At least one of $a, b$ is an edge point.* By exchanging the roles of $a$ and $b$ if
needed, assume $a = e(u, w; s)$. Put $r_0 = \min(d(s, p_0), d(s, p_1)) / 2 > 0$. If $b$ is a vertex
or lies on a different edge, take $r = r_0$; if $b = e(u, w; t)$ with $t \ne s$, take
$r = \min(r_0, d(t, s) / 2) > 0$. Then $b_{u,w,s,r}(a) = r > 0$ while $b_{u,w,s,r}(b) = 0$.
$\blacksquare$
