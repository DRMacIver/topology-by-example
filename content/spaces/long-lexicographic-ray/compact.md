---
value: false
status: lean
lean: TopologyByExample.LongLexicographicRayProfile.not_compactSpace
---
## Proof

The map $\iota : \omega_1 \to L$ defined by $\iota(\alpha) = (\alpha, m)$ is strictly order-preserving. It is continuous: for any $(\beta, t) \in L$, we have $\iota^{-1}(\{p : p > (\beta, t)\}) = \{\alpha : \alpha > \beta\}$, while $\iota^{-1}(\{p : p < (\beta, t)\})$ equals $\{\alpha : \alpha \le \beta\}$ when $t > m$ and $\{\alpha : \alpha < \beta\}$ when $t = m$, all of which are open in [the first uncountable ordinal](../omega-one/index.md). Its complement $L \setminus \iota(\omega_1) = \bigcup_{\alpha < \omega_1} ((\alpha, m), (\alpha + 1, m))$ is open in $L$, so $\iota$ is a closed embedding of $\omega_1$ into $L$. Because [the first uncountable ordinal is not compact](../omega-one/compact.md) and closed subspaces of compact spaces are compact, $L$ is not compact. $\blacksquare$
