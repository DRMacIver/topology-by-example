---
name: An open extension is completely normal iff the space is
kind: transfer
operator: open-extension
rule: iff-all
property: completely-normal
status: lean
lean: TopologyByExample.OpenExtension.completelyNormalSpace_iff
---
## Statement

$X^{\triangledown}$ is [completely normal](../properties/completely-normal.md) if and only if $X$ is completely normal.

## Proof

*If $X$ is completely normal.* Let $A, B \subseteq X^{\triangledown}$ be separated: $\overline{A} \cap B = \emptyset = A \cap \overline{B}$. If one of them is empty, they have disjoint open neighbourhoods $\emptyset$ and $X^{\triangledown}$. Otherwise $p$ lies in the closure of each, since every open set containing $p$ is $X^{\triangledown}$; so $p \notin A \cup B$. The closure in $X$ of a subset of $X$ is its closure in $X^{\triangledown}$ intersected with $X$, so $A$ and $B$ are separated in $X$. They have disjoint open neighbourhoods in $X$, which are open in $X^{\triangledown}$.

*If $X^{\triangledown}$ is completely normal.* By the theorem that [$X$ is an open subspace of $X^{\triangledown}$](open-extension-open-subspace.md), $X$ is a subspace of $X^{\triangledown}$, so it is completely normal by the theorem that [subspaces of completely normal spaces are completely normal](subspace-completely-normal.md). $\blacksquare$
