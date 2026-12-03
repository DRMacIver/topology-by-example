---
value: false
status: lean
lean: TopologyByExample.CompleteErdosInfinity.not_sigmaCompactSpace
---
Suppose $X$ were σ-compact. For each $n \in \mathbb{N}$, the closed set
$$D_n = \{z \in X : d(z, p) \ge 1/(n + 1)\}$$
would be σ-compact (by intersecting it with a countable cover of $X$ by compact sets), so their union $X \setminus \{p\} = \bigcup_{n \in \mathbb{N}} D_n$ would also be σ-compact. The continuous map $(u, t) \mapsto t^{-2} u$ maps $X \setminus \{p\}$ onto $E_d$, and continuous images of compact sets are compact, so $E_d$ would be σ-compact.

However, $E_d$ is not σ-compact: since $E_d$ is closed in $H$ and hence completely metrizable, a countable compact cover of $E_d$ would yield a compact subset $K \subseteq E_d$ with nonempty interior by the Baire category theorem. Taking a finitely supported point $x \in \operatorname{int}(K)$ and a dyadic value $2^{-m}$ smaller than the radius of a ball around $x$ contained in $K$, inserting $2^{-m}$ in successive zero coordinates of $x$ produces an [infinite uniformly separated sequence in $K$](../../theorems/compact-metric-no-separated-sequence.md), as in the [compact-interior proof for $E_c$](../complete-erdos-space/results/compact-interior.md), a contradiction. $\blacksquare$
