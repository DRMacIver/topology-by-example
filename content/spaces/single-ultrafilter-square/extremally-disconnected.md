---
value: false
status: lean
lean: TopologyByExample.CoreProductTransfers.singleUltrafilterSquare_not_extremallyDisconnected
---
Let $p$ be the non-isolated point of the [single ultrafilter space](../single-ultrafilter/index.md), and let $U = \{(n, n) : n \in \mathbb{N}\}$. Each point $(n, n)$ is isolated, so $U$ is open. Any open neighbourhood of $(p, p)$ contains $(A \cup \{p\}) \times (B \cup \{p\})$ with $A, B$ in the ultrafilter; then $A \cap B$ is nonempty, so $(p, p) \in \overline{U}$. If $\overline{U}$ were open, it would contain $(A \cup \{p\}) \times (B \cup \{p\})$ for some sets $A, B$ in the free ultrafilter. Because $A \cap B$ is infinite, there exist distinct $m, n \in A \cap B$, giving $(m, n) \in \overline{U}$. However, $\{(m, n)\}$ is an open neighbourhood of $(m, n)$ disjoint from $U$, a contradiction. $\blacksquare$
