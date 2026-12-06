---
name: Radial compact Hausdorff spaces are sequentially compact
kind: implication
hypotheses:
- radial
- compact
- t2
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactHausdorff.radial_compact_t2_seqCompact
---
## Statement

Every [radial](../properties/radial.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence in $X$. If some value repeats infinitely often, it yields a constant convergent subsequence. Otherwise compactness produces a cluster point $x$ of $(x_n)$ lying in $\overline{\{x_n : n \in \mathbb{N}\} \setminus \{x\}}$. By radiality there is a well-ordered subset $S \subseteq \{x_n\} \setminus \{x\}$ converging to $x$. Since $S$ is countable, it has a monotone cofinal sequence converging to $x$; because $X$ is $T_1$ and $x \notin S$, the indices of its terms in $(x_n)$ are unbounded, yielding a convergent subsequence of $(x_n)$. $\blacksquare$
