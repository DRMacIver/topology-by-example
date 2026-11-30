---
name: Paths stay in vertical segments
status: lean
lean: TopologyByExample.LexicographicSquare.joined_iff
order: 2
---
## Statement

Two points $(a, b)$ and $(c, d)$ of $I^2$ are joined by a path if and only if
$a = c$.

## Proof

*If $a = c$.* The map $\varphi : I \to I^2$, $\varphi(t) = (a, t)$, is continuous.
Indeed, the preimage of an open ray $\{s : s < (e, f)\}$ is $I$ if $a < e$,
$\emptyset$ if $e < a$, and $\{t : t < f\}$ if $e = a$; the preimage of
$\{s : s > (e, f)\}$ is likewise $\emptyset$, $I$ or $\{t : t > f\}$. These sets
are open in $I$, and the open rays form a subbase. So
$t \mapsto \varphi((1 - t) b + t d)$ is a path from $(a, b)$ to $(a, d)$.

*If $a \ne c$.* Exchanging the roles of the two points, we may assume that
$a < c$. Suppose that $\gamma : I \to I^2$ is a path from $p = (a, b)$ to
$q = (c, d)$. Its image $C = \gamma(I)$ is connected and contains $p$ and $q$, so
it contains every point $r$ with $p < r < q$: otherwise the open sets
$\{s : s < r\}$ and $\{s : s > r\}$ would split $C$ into two disjoint nonempty
sets open in $C$. For each $z$ with $a < z < c$, the open interval
$W_z = ((z, 0), (z, 1)) = \{z\} \times (0, 1)$ therefore lies in $C$, so
$\gamma^{-1}(W_z)$ is a nonempty open subset of $I$. These sets are pairwise
disjoint, since the sets $W_z$ are. Each of them contains a rational number, and
distinct ones contain distinct rationals, so there are only countably many of
them. But there are uncountably many $z$ with $a < z < c$. So no such path
exists. $\blacksquare$
