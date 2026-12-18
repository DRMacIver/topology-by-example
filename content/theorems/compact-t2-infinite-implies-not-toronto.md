---
name: Infinite compact Hausdorff spaces are not Toronto
kind: implication
hypotheses: [compact, t2, ~finite]
conclusion: ~toronto
status: lean
lean: TopologyByExample.TargetSpaceClosures.not_toronto_of_compact_t2_infinite
---
## Statement

No infinite [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space is a [Toronto space](../properties/toronto.md).

## Proof

Let $X$ be an infinite compact Hausdorff space. Since $X$ is infinite and Hausdorff, it is not discrete (a discrete compact space is finite), so it has a non-isolated point $p$. Removing $p$ leaves a subspace $X \setminus \{p\}$ of the same cardinality $|X|$ that is not closed in $X$ (as $p \in \overline{X \setminus \{p\}}$), hence not compact in the Hausdorff space $X$. Therefore $X \setminus \{p\}$ is a subspace of full cardinality not homeomorphic to $X$. $\blacksquare$
