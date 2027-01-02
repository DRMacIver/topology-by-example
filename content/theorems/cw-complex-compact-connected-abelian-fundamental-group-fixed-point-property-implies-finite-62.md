---
name: "CW-complex, Compact, Connected, Abelian fundamental group, Fixed-point property implies Finite fundamental group"
kind: implication
hypotheses: [cw-complex, compact, connected, abelian-fundamental-group, fixed-point-property]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.CWFirstHomology.finite_fundamentalGroup
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md) with an [abelian fundamental group](../properties/abelian-fundamental-group.md) and the [fixed-point property](../properties/fixed-point-property.md) has a [finite fundamental group](../properties/finite-fundamental-group.md).

## Proof

Let $X$ be a compact connected CW-complex with the fixed-point property. Then $X$ is
nonempty, [Hausdorff](cw-complex-implies-t2.md) and
[locally path connected](cw-complex-implies-locally-path-connected.md), hence
[path connected](connected-locally-path-connected-implies-path-connected.md); and it is
[normal](../properties/normal.md), since every
[CW-complex is perfectly normal](cw-complex-implies-perfectly-normal.md). Steps 1–4 show
that $H_1(X; \mathbb{Z})$ is finite.

*Step 1: if $U$ and $V$ are path connected open sets with $U \cup V = X$, then
$U \cap V$ is path connected.* Suppose that $x, y \in U \cap V$ are not joined by a path in
$U \cap V$. Let $P$ be the path component of $x$ in $U \cap V$ and let
$Q = (U \cap V) \setminus P$. Both are open, since $X$ is locally path connected, and
$y \in Q$. A path in a Hausdorff space between distinct points
[contains an injective one](hausdorff-path-contains-arc.md), so there are injective paths
$\alpha$ in $U$ and $\beta$ in $V$ from $x$ to $y$; write $|\alpha|$ for the image of
$\alpha$. The compact set $|\alpha| \cap |\beta|$ lies in
$P \cup Q$, so $\beta^{-1}(|\alpha| \cap P)$ and $\beta^{-1}(|\alpha| \cap Q)$ are disjoint
compact subsets of $[0,1]$, and they contain $0$ and $1$ respectively. Choose $s_0$ in the
first and $s_1$ in the second at the least possible distance. No parameter strictly between
them belongs to either set, so $\beta$ misses $|\alpha|$ there. Put $p = \beta(s_0) \in P$
and $q = \beta(s_1) \in Q$. Let $\beta'$ be the part of $|\beta|$ between $p$ and $q$, and
$\alpha'$ the part of $|\alpha|$ between $p$ and $q$. These two arcs meet only in $p$ and
$q$, so $C = \alpha' \cup \beta'$ is a simple closed curve. Let
$$h : S^1 \to C$$
be a homeomorphism with $h(1) = p$ and $h(-1) = q$ that maps the upper half circle onto
$\alpha'$ and the lower half circle onto $\beta'$.

We construct a continuous $r : X \to S^1$ with $r(h(z)) = z$ for all $z \in S^1$. The closed
set $(X \setminus V) \cup \alpha'$ lies in $U$, so by normality there is a closed set
$A \subseteq U$ whose interior contains it. Put
$B = (X \setminus \operatorname{int} A) \cup \beta'$, a closed subset of $V$. Then
$A \cup B = X$, and $A \cap B \subseteq U \cap V$ is the disjoint union of the closed sets
$S = A \cap B \cap P$ and $T = A \cap B \cap Q$, with $p \in S$ and $q \in T$. By
[Urysohn's lemma](urysohns-lemma.md), applied in $X$ and rescaled, there are continuous
functions
$$\theta_A : A \to [0, \tfrac12], \quad \theta_A = 0 \text{ on } S,\ \theta_A = \tfrac12 \text{ on } T,
\qquad
\theta_B : B \to [\tfrac12, 1], \quad \theta_B = 1 \text{ on } S,\ \theta_B = \tfrac12 \text{ on } T.$$
The functions $e^{2\pi i \theta_A}$ and $e^{2\pi i \theta_B}$ agree on $A \cap B$, so together
they define a continuous $f : X \to S^1$. For $t \in [0,1]$ put
$$c(h(e^{2\pi i t})) = \begin{cases} t - \theta_A(h(e^{2\pi i t})), & t \le \tfrac12, \\
t - \theta_B(h(e^{2\pi i t})), & t \ge \tfrac12. \end{cases}$$
Both formulas give $0$ at $t = \tfrac12$, and $c$ is $0$ for $t = 0$ and for $t = 1$, so $c$
is a well-defined continuous real function on the closed set $C$. By the
[Tietze extension theorem](separable-banach-tietze.md) it extends to a continuous $u : X \to \mathbb{R}$. Put $r = f e^{2\pi i u}$. Then
$r(h(e^{2\pi i t})) = e^{2\pi i t}$, as required.

Now consider the continuous map $g : X \to X$, $g(w) = h(-r(w))$. If $g(w) = w$, then
$r(w) = r(h(-r(w))) = -r(w)$, which is impossible. So $g$ has no fixed point,
contradicting the fixed-point property.

*Step 2: every continuous $f : X \to S^1$ has the form $f = e^{2\pi i \theta}$ for a
continuous $\theta : X \to \mathbb{R}$.* Let $W_1 = f^{-1}(S^1 \setminus \{1\})$ and
$W_2 = f^{-1}(S^1 \setminus \{-1\})$. These open sets cover $X$, and there are continuous
$\theta_i : W_i \to \mathbb{R}$ with $f = e^{2\pi i \theta_i}$ on $W_i$. Form a graph
$\Gamma$, possibly with multiple edges. Its vertices are the path components of $W_1$ and
those of $W_2$, and its edges are the path components of $W_1 \cap W_2$; each edge joins the
component of $W_1$ and the component of $W_2$ that contain it. All these components are
open.

The graph $\Gamma$ is connected. Otherwise its vertices split into two nonempty classes with
no edge between them, and the unions of the two classes are disjoint nonempty open sets
covering the connected space $X$.

The graph $\Gamma$ has no cycle. Suppose that there is one. It passes through some path
component $K$ of $W_1$ by two different edges $e$ and $e'$, whose other ends $L$ and $L'$
(possibly equal) are joined in $\Gamma$ without using $K$. Let $V$ be the union of $W_2$ and
the path components of $W_1$ other than $K$. The sets $L$ and $L'$ lie in one path
component $V'$ of $V$. Every path component of $V$ meets $K$: otherwise it would be open, and
so would its complement, which is the union of $K$ and the other path components of $V$,
contradicting the connectedness of $X$. So the union $U'$ of $K$ and the path components of
$V$ other than $V'$ is path connected. Both $U'$ and $V'$ are open, and $U' \cup V' = X$. By
Step 1 the set $U' \cap V' = K \cap V'$ is path connected. It is contained in
$W_1 \cap W_2$, since $K$ is disjoint from the other path components of $W_1$, and it contains
$e$ and $e'$, which are different path components of $W_1 \cap W_2$. This is a
contradiction.

So $\Gamma$ is a tree. On each edge the function $\theta_1 - \theta_2$ is continuous with
integer values, hence constant. Choose a root of $\Gamma$. Working outwards from the root,
add to $\theta_1$ or $\theta_2$ on each further vertex the integer that makes it agree, on
the edge towards the root, with the function already fixed on the previous vertex. The
adjusted functions agree on every edge, so they define a continuous
$\theta : X \to \mathbb{R}$ with $f = e^{2\pi i \theta}$.

*Step 3: every homomorphism $\varphi : \pi_1(X, v) \to \mathbb{Z}$ is zero.* All basepoints
give isomorphic groups, so let $v$ be a $0$-cell. We use the
cellular approximation theorem: a path in $X$ between points of a skeleton $X^n$, the union of
the cells of dimension at most $n$, is homotopic in $X$, with its ends fixed, to a path in
$X^n$ if $n \ge 1$. So $X^1$ is a connected graph, and every element of $\pi_1(X, v)$ is
represented by a loop in $X^1$. Let $M$ be a *maximal tree* in $X^1$, that is, a subgraph that
is a tree and contains every $0$-cell. Define $f : X^1 \to S^1$ by sending $M$ to $1$
and winding each remaining edge $\varepsilon$ around $S^1$ with degree
$\varphi([\ell_\varepsilon])$, where $\ell_\varepsilon$ is the loop that runs in $M$ from $v$
to the start of $\varepsilon$, along $\varepsilon$, and back in $M$ to $v$. The classes of the
loops $\ell_\varepsilon$ generate $\pi_1(X^1, v)$, so for every loop $\ell$ in $X^1$ at $v$ the
*winding number* of $f \circ \ell$, the integer that represents it in
$\pi_1(S^1, 1) \cong \mathbb{Z}$, is $\varphi([\ell])$, with $[\ell]$ taken in $\pi_1(X, v)$.
The boundary loop of a $2$-cell is freely homotopic in $X^1$ to a loop at $v$ that is
nullhomotopic in $X$, so its image under $f$ has winding number $0$, and $f$ extends over the
$2$-cell. For $n \ge 2$ the sphere $S^n$ is simply connected, so every map $S^n \to S^1$ lifts to
$\mathbb{R}$ and is nullhomotopic. Therefore $f$ extends over the
cells of higher dimension, one dimension at a time; the result is continuous on $X$ by the
weak topology. Every element of $\pi_1(X, v)$ comes from a loop in $X^1$, so
$f_* = \varphi$. By Step 2, $f$ factors through $\mathbb{R}$, so $f_* = 0$.

*Step 4: $H_1(X; \mathbb{Z})$ is finite.* By the
[Hurewicz theorem in degree one](degree-one-hurewicz.md) there is a surjective homomorphism
$\pi_1(X, v) \to H_1(X; \mathbb{Z})$, so by Step 3 every homomorphism
$H_1(X; \mathbb{Z}) \to \mathbb{Z}$ is zero. The
[homology of a compact CW-complex is finitely generated](cw-compact-implies-finitely-generated-homology.md),
and a finitely generated abelian group is the direct sum of a finite group and a free
abelian group. The free part is $0$, so $H_1(X; \mathbb{Z})$ is finite.

*Conclusion.* Suppose now that the fundamental group of $X$ is abelian. Then for every
$x \in X$ the group $\pi_1(X, x)$ is its own abelianisation, so it is
[isomorphic to $H_1(X; \mathbb{Z})$](degree-one-hurewicz.md) and therefore finite.
$\blacksquare$
