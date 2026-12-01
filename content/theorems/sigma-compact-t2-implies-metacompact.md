---
name: Hausdorff sigma-compact spaces are metacompact
kind: implication
hypotheses: [sigma-compact, t2]
conclusion: metacompact
status: lean
lean: TopologyByExample.metacompactSpace_of_sigmaCompactSpace_of_t2Space
---
## Statement

Every Hausdorff sigma-compact space is metacompact.

## Proof

Write the space as a countable union of compact sets $K_n$, which are closed
by the Hausdorff condition. Given an open cover, choose a finite subfamily
covering each $K_n$. From every member of the $n$th chosen subfamily remove
$K_0\cup\cdots\cup K_{n-1}$. The resulting sets remain open and refine the
original cover. They cover the space: a point first appearing in $K_n$ remains
in one of the sets chosen for $K_n$. A point in $K_N$ belongs to none of the
sets from stages greater than $N$, and each earlier stage is finite. Thus the
refinement is point finite. $\blacksquare$
