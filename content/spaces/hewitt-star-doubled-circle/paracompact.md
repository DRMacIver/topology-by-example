---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.hewittStarDoubledCircle_not_paracompactSpace
---
## Proof

Choose $i \in J$ such that $\Gamma(i) = (0, 1)$, where $1 \in S^1 \subseteq B$ is distinct from the anchor point $z_0 = -1$. We show that $c_i : T \to X$ is a closed embedding of the [Bernstein–Niemytzki corkscrew](../bernstein-niemytzki-corkscrew/index.md) $T$ into $X$, and that $T$ is not paracompact.

*The map $c_i$ is a closed embedding.* By definition of the final topology on $X$, $c_i$ is continuous. Because $c_i(a^+) = 1 \ne -1 = c_i(a^-)$ and neither endpoint lies in $\{i\} \times \mathbb{Z} \times N$, the map $c_i$ is injective. Let $F \subseteq T$ be closed. The preimage $\iota^{-1}(c_i(F)) \subseteq \{1, -1\}$ is finite, hence closed in the T₁ space $B$. For $j = i$, injectivity of $c_i$ gives $c_i^{-1}(c_i(F)) = F$, which is closed in $T$. For $j \ne i$, no ordinary point $(k, y) \in T$ maps under $c_j$ into $c_i(F)$ (since $c_j(k, y) = (j, k, y)$ has first coordinate $j \ne i$ and does not lie in $B$), so $c_j^{-1}(c_i(F)) \subseteq \{a^-, a^+\}$ is finite, hence closed in the [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md) (in particular T₁) space $T$. By definition of the topology on $X$, $c_i(F)$ is closed in $X$. Thus $c_i$ is a continuous injective closed map, hence a closed embedding.

*$T$ is not paracompact.* Suppose that $T$ were paracompact. Since $T$ is [Hausdorff](../bernstein-niemytzki-corkscrew/t2.md) and [paracompact Hausdorff spaces are normal](../../theorems/paracompact-t2-implies-normal.md), $T$ would be normal. By [Urysohn's lemma](../../theorems/urysohns-lemma.md), the disjoint closed singletons $\{a^-\}$ and $\{a^+\}$ would be separated by a continuous real-valued function on $T$, contradicting the fact that every continuous real-valued function on $T$ takes the same value at $a^-$ and $a^+$ (as shown on the [not functionally Hausdorff](../bernstein-niemytzki-corkscrew/functionally-hausdorff.md) page).

Since [closed subspaces of paracompact spaces are paracompact](../../theorems/closed-subspace-paracompact.md), $X$ is not paracompact. $\blacksquare$
