---
name: Compact subsets have empty interior
status: lean
lean: TopologyByExample.CompleteErdos.interior_eq_empty_of_isCompact
---
## Statement

Every compact subset of $E_c$ has empty interior.

## Proof

Suppose a compact subset $K \subseteq E_c$ has nonempty interior. Because the finitely supported points are dense in $E_c$ (as shown in the [separability proof](../separable.md)), there is a point $x \in \operatorname{int}(K)$ supported in the first $N$ coordinates (so $x_i = 0$ for all $i \ge N$). Choose $\varepsilon > 0$ with $B(x, \varepsilon) \subseteq K$, and choose a positive reciprocal $a = 1/(k + 1) \in A$ with $a < \varepsilon$.

For each $n \in \mathbb{N}$, let $u^{(n)} \in E_c$ be obtained from $x$ by setting coordinate $N + n$ to $a$ and leaving all other coordinates unchanged. Then $\lVert u^{(n)} - x \rVert_2 = a < \varepsilon$, so $u^{(n)} \in K$. For $n \ne m$, the vectors $u^{(n)}$ and $u^{(m)}$ differ by $a$ in coordinates $N + n$ and $N + m$, so $\lVert u^{(n)} - u^{(m)} \rVert_2 = \sqrt{2}\,a \ge a$. This yields an [infinite uniformly separated sequence in a compact metric space](../../../theorems/compact-metric-no-separated-sequence.md), a contradiction. $\blacksquare$
