---
value: true
status: lean
lean: TopologyByExample.WideBranchTree.noetherian
---
We show that [every subspace is compact](../../properties/noetherian.md).
Along a branch $B_b$, an open set containing a node contains every
later node. Indeed, if the node belongs to $U_F$, its string differs
from each $c\in F$ at some coordinate. Every later node of $B_b$
retains each of these differences.

Let $K\subseteq X$ and take a cover of $K$ by open sets of $X$.
If $K\subseteq\{q\}$ it is finite. Otherwise choose a member covering
a point of $K$ other than $q$. This member contains some $U_F$,
so the uncovered points lie on the finitely many branches $B_b$
with $b\in F$. For each such branch meeting $K$, choose a member
covering the node of least level in $K\cap B_b$. It covers the whole
intersection. These choices give a finite subcover. $\blacksquare$

The space is therefore
[hereditarily Lindelöf](../../theorems/noetherian-implies-hereditarily-lindelof.md)
and has [countable spread](../../theorems/hereditarily-lindelof-implies-countable-spread.md).
Since $X$ itself is [compact](../../theorems/noetherian-implies-compact.md),
it admits no [$k$-cover](../../properties/k-lindelof.md) and is $k$-Lindelöf.
