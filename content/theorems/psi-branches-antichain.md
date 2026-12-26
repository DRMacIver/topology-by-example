---
name: 'Branch families are never maximal almost disjoint'
kind: general
status: lean
lean: TopologyByExample.PsiPartitions.branches.not_maximal
---
## Statement

For any $T\subseteq 2^{\mathbb N}$ the
[family of branches](../families/psi-spaces/index.md) on $T$ is
not maximal almost disjoint.

## Proof

For each $n$ take the string consisting of $n$ zeros followed by
a single one. These strings are pairwise incomparable under extension.
Their codes form an infinite set meeting each branch trace in at
most one element. $\blacksquare$
