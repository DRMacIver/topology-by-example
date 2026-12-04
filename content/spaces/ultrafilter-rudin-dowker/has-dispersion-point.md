---
value: false
status: lean
lean: TopologyByExample.UltrafilterRudinDowker.not_hasDispersionPoint
---
Let $p \in X$, and set $S = \iota_{\mathbb{N}}(\mathbb{N}) \setminus \{p\} \subseteq X \setminus \{p\}$. Because $\mathbb{N}$ is infinite, $S$ has at least two points.

Suppose $U$ and $V$ are open subsets of $X$ that both meet $S$. Then $U$ and $V$ are nonempty, so $\iota_{\mathbb{N}}^{-1}(U) \in F$ and $\iota_{\mathbb{N}}^{-1}(V) \in F$. Moreover $\iota_{\mathbb{N}}^{-1}(X \setminus \{p\})$ is either $\mathbb{N}$ (when $p \in \iota_R(R)$) or $\mathbb{N} \setminus \{k\}$ (when $p = \iota_{\mathbb{N}}(k)$), and in either case belongs to the free ultrafilter $F$. Therefore $\iota_{\mathbb{N}}^{-1}(U) \cap \iota_{\mathbb{N}}^{-1}(V) \cap \iota_{\mathbb{N}}^{-1}(X \setminus \{p\}) \in F$, so it contains some $n \in \mathbb{N}$, giving $\iota_{\mathbb{N}}(n) \in S \cap U \cap V$. Hence $S$ is not the union of two disjoint nonempty sets open in $S$, so $S$ is a connected subset of $X \setminus \{p\}$ with at least two points. Thus $X \setminus \{p\}$ is not totally disconnected, and $X$ has no [dispersion point](../../properties/has-dispersion-point.md). $\blacksquare$
