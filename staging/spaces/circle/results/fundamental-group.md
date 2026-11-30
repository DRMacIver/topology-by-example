---
name: The fundamental group is $\mathbb{Z}$
status: lean
lean: TopologyByExample.Circle.nonempty_fundamentalGroup_mulEquiv_int
order: 1
---
## Statement

For every point $x \in S^1$, the fundamental group $\pi_1(S^1, x)$ is isomorphic to
the additive group $\mathbb{Z}$ of integers.

## Proof

The map $p : \mathbb{R} \to S^1$, $p(t) = e^{it}$, is continuous and surjective, and
$p(s) = p(t)$ exactly when $s - t \in 2\pi\mathbb{Z}$. It is a covering map: for
$t \in \mathbb{R}$, the open arc $U = p((t - \pi/2, t + \pi/2))$ is a neighbourhood of
$p(t)$, and $p^{-1}(U)$ is the disjoint union of the open intervals
$(t - \pi/2 + 2\pi n, t + \pi/2 + 2\pi n)$, $n \in \mathbb{Z}$, each mapped
homeomorphically onto $U$ by $p$. The translations $s \mapsto s + 2\pi n$ act on
$\mathbb{R}$ and permute each fibre of $p$ simply transitively.

Fix $t_0$ with $p(t_0) = x$. By the path lifting property of covering maps, every
loop $\gamma$ at $x$ lifts to a unique path $\tilde\gamma$ in $\mathbb{R}$ starting
at $t_0$, and by the homotopy lifting property, homotopic loops (relative to their
endpoints) have lifts with the same endpoint. Since $p(\tilde\gamma(1)) = x$, the
endpoint is $t_0 + 2\pi n$ for a unique integer $n = \deg \gamma$, the *winding
number* of $\gamma$. This defines a map $\deg : \pi_1(S^1, x) \to \mathbb{Z}$.

*It is a homomorphism.* If $\gamma$ and $\eta$ are loops at $x$ with winding numbers
$m$ and $n$, the lift of the concatenation $\gamma \cdot \eta$ from $t_0$ is the
lift of $\gamma$ followed by the translate by $2\pi m$ of the lift of $\eta$, and it
ends at $t_0 + 2\pi(m + n)$.

*It is surjective.* The loop $u \mapsto p(t_0 + 2\pi n u)$ lifts to
$u \mapsto t_0 + 2\pi n u$ and has winding number $n$.

*It is injective.* If $\deg \gamma = 0$, the lift $\tilde\gamma$ is a loop at $t_0$
in $\mathbb{R}$. The straight-line homotopy
$H(u, s) = (1 - s)\tilde\gamma(u) + s t_0$ contracts it to the constant loop
relative to the endpoints, and $p \circ H$ contracts $\gamma$ to the constant loop
at $x$. $\blacksquare$
