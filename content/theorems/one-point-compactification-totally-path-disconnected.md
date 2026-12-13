---
name: A one-point compactification is totally path disconnected iff the space is
kind: transfer
operator: one-point-compactification
rule: iff-all
property: totally-path-disconnected
status: lean
lean: TopologyByExample.CoreOnePointTransfers.totallyPathDisconnectedSpace_onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) $X^*$ is
[totally path disconnected](../properties/totally-path-disconnected.md) if and only if $X$ is
totally path disconnected.

## Proof

*If $X$ is totally path disconnected.* Every totally path disconnected space is
[T₁](totally-path-disconnected-implies-t1.md), so $X^*$ is also
[T₁](one-point-compactification-t1.md). Let $\gamma : I \to X^*$ be a path. If $\gamma(I)$ does
not meet $X$, then $\gamma$ is constant at $\infty$. Otherwise choose $t_0 \in I$ with
$\gamma(t_0) = x_0 \in X$, and set $S = \{t \in I : \gamma(t) = x_0\}$. Because $X^*$ is T₁, the
singleton $\{x_0\}$ is closed, so $S$ is closed in $I$. On the other hand, $U = \gamma^{-1}(X)$
is open in $I$. For any $t \in S$, there is an open interval $J \subseteq U$ around $t$ in $I$;
for every $s \in J$, restricting $\gamma$ to the segment between $t$ and $s$ gives a path in $X$
joining $x_0$ to $\gamma(s)$, so $\gamma(s) = x_0$ by total path disconnectedness of $X$. Thus
$S$ is also open in $I$. Since $I$ is connected and $t_0 \in S$, we have $S = I$, so
$\gamma(0) = x_0 = \gamma(1)$.

*If $X^*$ is totally path disconnected.* The inclusion of $X$ in $X^*$ is continuous and
injective. If $x, y \in X$ are joined by a path $\gamma$ in $X$, then $\gamma$ followed by the
inclusion is a path in $X^*$ joining $x$ and $y$, so $x = y$. $\blacksquare$
