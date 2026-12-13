---
name: Extremal disconnectedness passes from an Alexandroff duplicate to its space
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [~result.extremally-disconnected, arg1.extremally-disconnected]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.extremallyDisconnected_of_duplicate
---
## Statement

If the [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[extremally disconnected](../properties/extremally-disconnected.md), then $X$ is
extremally disconnected.

## Proof

Let $U \subseteq X$ be open. Its preimage $p^{-1}(U)$ under the continuous projection
$p : D(X) \to X$ is open in $D(X)$, so $\overline{p^{-1}(U)}$ is open in $D(X)$, and
$i^{-1}(\overline{p^{-1}(U)})$ is open in $X$. For any $x \in X$, continuity of $i$ gives
$x \in \overline{U} \implies i(x) \in \overline{i[U]} \subseteq \overline{p^{-1}(U)}$,
while continuity of $p$ gives
$i(x) \in \overline{p^{-1}(U)} \implies x = p(i(x)) \in \overline{p[p^{-1}(U)]} \subseteq \overline{U}$.
Hence $\overline{U} = i^{-1}(\overline{p^{-1}(U)})$ is open in $X$. $\blacksquare$
