---
value: true
status: lean
lean: TopologyByExample.BernsteinLadderTree.omegaChooseGroupable
---
There is a [continuous map $f$](omega-rothberger.md) onto $X$ from the Alexandroff duplicate $D$ of the
[ladder tree with countable exceptional sets](../countable-ladder-tree/index.md). The latter is a
[Lindelöf](../countable-ladder-tree/lindelof.md) [P-space](../countable-ladder-tree/p-space.md), so
[each of its ω-covers has a groupable ω-subcover](../../theorems/lindelof-p-space-implies-omega-choose-groupable.md), and
[the same holds for $D$](../../theorems/alexandroff-duplicate-selection-lift.md).

Let $\mathcal U$ be an ω-cover of $X$. The sets $f^{-1}(U)$ with $U\in\mathcal U$ form an ω-cover of $D$, and distinct $U$
have distinct preimages, since $f$ is onto. Take a groupable ω-subcover, with pairwise disjoint finite blocks
$\{f^{-1}(U):U\in\mathcal B_n\}$. The sets $\mathcal B_n\subseteq\mathcal U$ are finite and pairwise disjoint. A finite
subset of $X$ is the image under $f$ of a finite subset of $D$, so for all but finitely many $n$ it is contained in some
member of $\mathcal B_n$. $\blacksquare$
