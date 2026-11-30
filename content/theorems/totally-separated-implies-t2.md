---
name: Totally separated spaces are Hausdorff
kind: implication
hypotheses: [totally-separated]
conclusion: t2
cross_ids:
  pi-base: [T000032, T000048, T000086]
status: lean
lean: instance
---
## Statement

Every [totally separated](../properties/totally-separated.md) space is Hausdorff.

## Proof

Let $x \ne y$. By total separatedness there are disjoint open sets $U \ni x$ and
$V \ni y$ (whose union is the whole space). $\blacksquare$
