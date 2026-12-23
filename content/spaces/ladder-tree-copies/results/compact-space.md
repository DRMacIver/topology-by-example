---
name: The compact space is KC and compactly generated
order: 4
status: lean
lean: TopologyByExample.LadderTreeCopies.compactSpace_kc_k2
---
## Statement

Every compact subset of $K$ is closed, and $K$ is [compactly generated](../../../properties/k2-space.md).

## Proof

*Compact sets are closed.* The tree $Y$ is [Hausdorff](tree-separation.md) and
[compactly generated](tree-compactly-generated.md). The one-point compactification of such a space
[is KC](../../../theorems/one-point-compactification-kc-space-of-compactly-generated.md).

*The space is compactly generated.* Let $A\subseteq K$ be a set whose preimage under every continuous map from a compact
Hausdorff space to $K$ is closed. Then $A\cap Y$ has the same property for maps to $Y$, so $A\cap Y$ is closed in $Y$. If
$\infty\in A$, then $A$ is closed. Let $\infty\notin A$. We show that $A$ is compact, so that $A$ is closed in $K$.
Suppose not. By the [description of compact sets](tree-compact-sets.md) there is an infinite sequence $c$ such that
every $A\cap[c|n]$ contains a point $a_n\ne c$. Let $C\subseteq Y$ be compact. By the same description $C$ misses $a_n$ for
all large $n$. So $a_n\to\infty$ in $K$. This gives a continuous map from the compact Hausdorff space
$\mathbb N\cup\{\infty\}$, a convergent sequence with its limit, to $K$. The preimage of $A$ is $\mathbb N$, which is not
closed. This is a contradiction. $\blacksquare$
