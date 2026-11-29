---
value: true
status: lean
lean: TopologyByExample.SorgenfreyLine.instLindelofSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $\mathbb{S}$. We find a countable
subfamily that still covers.

For each $x \in \mathbb{R}$ choose $U_x \in \mathcal{U}$ and $b_x > x$ with
$[x, b_x) \subseteq U_x$. The real line with its usual order and the Euclidean
topology (its order topology) is second countable, so by the theorem that
[countably many half-open intervals cover a second countable linear order](../../theorems/countable-cover-by-half-open-intervals.md)
there is a countable set $T \subseteq \mathbb{R}$ with
$\mathbb{R} = \bigcup_{x \in T} [x, b_x)$. Then the countable family
$\{U_x : x \in T\}$ covers $\mathbb{S}$. $\blacksquare$
