---
name: Scattered compact Hausdorff spaces are sequentially compact
kind: implication
hypotheses:
- compact
- t2
- scattered
conclusion: sequentially-compact
status: lean
lean: TopologyByExample.CompactHausdorff.compact_t2_scattered_seqCompact
---
## Statement

Every [scattered](../properties/scattered.md) [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is [sequentially compact](../properties/sequentially-compact.md).

## Proof

Given a sequence $(x_n)$ with no value repeated infinitely often, its set $L$ of cluster points is nonempty by compactness. Since $X$ is scattered, $L$ has an isolated point $x$. By regularity there is an open neighbourhood $V$ of $x$ with $\overline{V} \cap L = \{x\}$. The subsequence of terms lying in $V$ is infinite and cannot have any cluster point in $\overline{V} \setminus \{x\}$, so by compactness it converges to $x$. $\blacksquare$
