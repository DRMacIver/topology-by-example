---
property: collectionwise-hausdorff
value: false
when: [countable-tightness, large-region]
status: lean
lean: TopologyByExample.CountableDeletion.not_collectionwiseHausdorff
---
Choose a nonempty open subspace $W$ of $X$ in which every nonempty
open set is uncountable. For $x\in W$, every neighbourhood of $x$
meets $W\setminus\{x\}$. By countable tightness, there is a countable
$A\subseteq W\setminus\{x\}$ with $x$ in its closure in $X$.

In $X'$ the set $A\cup\{x\}$ is closed discrete since all its subsets
are [closed](countable-sets-closed.md). Suppose its points had pairwise
disjoint open neighbourhoods $U_y$ in $X'$. Choose for each $y$ an
open neighbourhood $V_y\subseteq W$ in $X$ with $V_y\setminus U_y$
countable. For distinct $y,z$ the intersection $V_y\cap V_z$ is
countable, so it is empty. Thus $V_x$ misses $A$, a contradiction. $\blacksquare$
