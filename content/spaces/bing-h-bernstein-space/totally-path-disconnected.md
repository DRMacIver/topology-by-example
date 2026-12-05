---
value: true
status: lean
lean: TopologyByExample.BingHBernsteinSpace.totallyPathDisconnectedSpace
---
## Proof

Let $\gamma : I \to B(X)$ be a path. We show that $\gamma(0) = \gamma(1)$.

*Case 1: $\gamma$ meets some open edge, say $\gamma(t_0) = e(x, y; s)$.* Put
$K = \gamma^{-1}(\{e(x, y; s)\}) \subseteq I$. Since $B(X)$ is [Hausdorff](t2.md), $K$ is closed
in $I$ and contains $t_0$. For any $t \in K$, the open edge $O = \{e(x, y; u) : u \in A^\circ\}$
pulls back to an open neighbourhood of $t$ in $I$, containing a convex subinterval $J \subseteq I$
around $t$. Composing $\gamma|_J$ with the inverse of the open embedding $u \mapsto e(x, y; u)$
produces a path in $A^\circ \subseteq A$; since
[Bernstein’s connected set $A$ is totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md),
$\gamma$ is constant on $J$, so $J \subseteq K$. Hence $K$ is clopen and nonempty in $I$, so
$K = I$ and $\gamma(0) = \gamma(1)$.

*Case 2: $\gamma(I) \subseteq v(X)$.* Since $v : X \to B(X)$ is an embedding, $\gamma$ lifts to a
path $\tilde{\gamma} : I \to X$. Because
[Bing’s Example H is zero-dimensional](../bing-example-h/zero-dimensional.md) and Hausdorff, it is
totally separated (by
[zero-dimensional T₀ spaces are totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md)),
hence totally disconnected and totally path disconnected (by
[totally disconnected spaces are totally path disconnected](../../theorems/totally-disconnected-implies-totally-path-disconnected.md)).
Thus $\tilde{\gamma}(0) = \tilde{\gamma}(1)$, so $\gamma(0) = \gamma(1)$. $\blacksquare$
