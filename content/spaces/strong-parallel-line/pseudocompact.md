---
value: true
status: lean
lean: TopologyByExample.StrongParallelLine.pseudocompactSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous, and suppose $|f|$ unbounded. For each $n$ the set
$\{p : |f(p)| > n\}$ is open and nonempty, so it meets the dense set $B$
([the upper line is dense](results/finer-than-double-arrow.md)): choose $q_n \in B$ with
$|f(q_n)| > n$. The [double arrow space](../double-arrow/index.md) is compact and first countable,
so some subsequence $(q_{n_k})$ converges in $D$ to a point $c$. It also converges to $c$ in $X$:
by the [description of the neighbourhoods](results/neighbourhoods.md), a neighbourhood of $c$ in
$X$ contains $V$ or $V \cap B$ for a neighbourhood $V$ of $c$ in $D$, and all the $q_{n_k}$ lie in
$B$. So $f(q_{n_k}) \to f(c)$ by continuity, and $|f(q_{n_k})|$ is bounded, whereas
$|f(q_{n_k})| > n_k \ge k$. This contradiction shows that $f$ is bounded. $\blacksquare$
