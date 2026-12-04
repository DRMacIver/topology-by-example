---
value: true
status: lean
lean: TopologyByExample.TychonoffCorkscrewBernsteinSpace.totallyPathDisconnectedSpace
---
## Proof

Let $\gamma : I \to B(X)$ be a path. We show that $\gamma(0) = \gamma(1)$.

*Case 1: $\gamma$ meets some open edge, say $\gamma(t_0) = e(x, y; s)$ for some $t_0 \in I$,
$(x, y) \in E(X)$, and $s \in A^\circ$.* Set $K = \gamma^{-1}(\{e(x, y; s)\}) \subseteq I$. Because
$B(X)$ is [Hausdorff](t2.md), singletons are closed, so $K$ is closed in $I$ and contains $t_0$.
We show that $K$ is also open in $I$. Let $t \in K$. Because the open edge
$O = \{e(x, y; u) : u \in A^\circ\}$ is open in $B(X)$, the preimage $\gamma^{-1}(O)$ is an open
neighbourhood of $t$ in $I$, so there exists $\delta > 0$ such that
$J = (t - \delta, t + \delta) \cap I \subseteq \gamma^{-1}(O)$. For every $t' \in J$, the linear
segment $r \mapsto (1 - r)t + r t'$ ($r \in I$) lies inside $J \subseteq \gamma^{-1}(O)$. Composing
$\gamma$ on this segment with the inverse of the open embedding $u \mapsto e(x, y; u)$ yields a
path in $A^\circ \subseteq A$ from $s$ to the point $s' \in A^\circ$ with $\gamma(t') = e(x, y; s')$.
Because [Bernstein’s connected set $A$ is totally path disconnected](../bernstein-connected-set/totally-path-disconnected.md),
$s' = s$, so $t' \in K$. Thus $J \subseteq K$, showing that $K$ is open in $I$. Since $I$ is
connected and $t_0 \in K$, we have $K = I$, and therefore $\gamma(0) = e(x, y; s) = \gamma(1)$.

*Case 2: $\gamma(I) \subseteq v(X)$.* Because $v : X \to B(X)$ is an embedding, $\gamma$ lifts to a
continuous path $\tilde{\gamma} : I \to X$ with $v \circ \tilde{\gamma} = \gamma$. Since the
[Tychonoff corkscrew is regular](../tychonoff-corkscrew/regular.md) and
[scattered](../tychonoff-corkscrew/scattered.md), it is T₁ (as
[scattered spaces are T₀](../../theorems/scattered-implies-t0.md) and
[regular T₀ spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md)), hence totally
disconnected (as
[T₁ scattered spaces are totally disconnected](../../theorems/scattered-t1-implies-totally-disconnected.md)),
and hence totally path disconnected (as
[totally disconnected spaces are totally path disconnected](../../theorems/totally-disconnected-implies-totally-path-disconnected.md)).
Therefore $\tilde{\gamma}(0) = \tilde{\gamma}(1)$, so $\gamma(0) = \gamma(1)$. $\blacksquare$
