---
value: false
status: lean
lean: TopologyByExample.GraphProducts.ThreeSphere.nonhomogeneous
---
Write $G$ for the figure-eight, $c$ for its vertex and $L_1, L_2$ for its two
loops, so that $G = L_1 \cup L_2$ and $L_1 \cap L_2 = \{c\}$; let
$X = G \times S^3$, $P = L_1 \times S^3$ and $Q = L_2 \times S^3$. Let
$\rho\colon G \to L_1$ be the identity on $L_1$ and constant at $c$ on $L_2$, and
$r = \rho \times \mathrm{id}\colon X \to P$. Then $r$ is a retraction onto $P$, and
$r^{-1}(z) = \{z\}$ for $z \in P \setminus Q$. Fix $s_0 \in S^3$ and put
$p = (c, s_0)$.

*Claim: there is an open set $U \ni p$ of $P$ such that every continuous
$f\colon P \to P$ with $f(U) \subseteq U$ and $f(z) = z$ for $z \notin U$ satisfies
$U \subseteq f(P)$.* The space $P$ is homeomorphic to $S^1 \times S^3$, a
$4$-manifold, so there are an open $W \ni p$ in $P$ and a homeomorphism
$\varphi\colon W \to (-1,1)^4$ with $\varphi(p) = 0$. Let
$U = \varphi^{-1}((-\tfrac18,\tfrac18)^4)$ and $C = [-\tfrac12,\tfrac12]^4$. Such an
$f$ maps $\varphi^{-1}(C)$ into $W$, since it maps $U$ into $U$ and fixes the rest.
Given $y \in U$, put $w = \varphi(y)$ and
$F(v) = v - \varphi(f(\varphi^{-1}(v))) + w$ for $v \in C$. If
$\varphi^{-1}(v) \in U$, every coordinate of $v$, of $\varphi(f(\varphi^{-1}(v)))$ and
of $w$ has absolute value less than $\tfrac18$, so every coordinate of $F(v)$ has
absolute value less than $\tfrac38$; otherwise $f$ fixes $\varphi^{-1}(v)$ and
$F(v) = w$. So $F$ is a continuous map of $C$ into itself, and by Brouwer's
fixed-point theorem it has a fixed point $v$. Then
$\varphi(f(\varphi^{-1}(v))) = w$, that is, $f(\varphi^{-1}(v)) = y$.

Suppose now that $X$ is homogeneous. Since $G$ and $S^3$ are compact
CW-complexes ([figure-eight](../figure-eight/cw-complex.md),
[three-sphere](../three-sphere/cw-complex.md)) and compact Hausdorff spaces are
locally compact, $X$ is a compact
[CW-complex](../../theorems/product-cw-complex-locally-compact.md), so
[finite-dimensional](../../theorems/cw-complex-compact-implies-finite-dimensional.md),
and therefore
[strongly locally homogeneous](../../theorems/cw-complex-finite-dimensional-homogeneous-implies-strongly-locally-homogeneous.md).
So $p$ has an open neighbourhood $V \subseteq r^{-1}(U)$ such that for any two
points $a, b \in V$ some homeomorphism of $X$ maps $a$ to $b$ and fixes every point
outside $V$. The set $V$ contains a point $q = (y, s_0)$ with
$y \in L_2 \setminus \{c\}$; let $g$ be a homeomorphism of $X$ with $g(q) = p$
that fixes every point outside $V$.

Since $g$ is injective and $q \notin P$, the point $p$ is not in $g(P)$.

Let $f = r \circ g|_P\colon P \to P$. If $z \in P \setminus U$, then
$z \notin r^{-1}(U)$, so $z \notin V$ and $f(z) = r(z) = z$. If $z \in U$, either
$g(z) \in V$, and then $f(z) \in r(V) \subseteq U$, or $g(z) \notin V$, and then
$g(g(z)) = g(z)$, so $g(z) = z$ and $f(z) = z \in U$. By the claim,
$U \subseteq f(P)$.

The set $g(P)$ is compact, so closed in the Hausdorff space $X$, and it does not
contain $p$. Hence some point $b = (y', s_0)$ of $U$ with
$y' \in L_1 \setminus \{c\}$ lies outside $g(P)$. By the previous paragraph
$b = r(g(z))$ for some $z \in P$, and since $b \in P \setminus Q$ this forces
$g(z) = b$, so $b \in g(P)$, a contradiction. So $X$ is not homogeneous.
$\blacksquare$
