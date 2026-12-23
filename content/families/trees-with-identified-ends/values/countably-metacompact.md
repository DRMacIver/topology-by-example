---
property: countably-metacompact
when: [all-ends]
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.countablyMetacompactSpace
lean_proof: "by subst h_all_ends; exact TopologyByExample.BranchingSequences.GluedTree.countablyMetacompactSpace"
---
Here $B=T$, and so $L=T$. We show that every closed set is a countable intersection of open sets. By the [properties of spaces with identified pairs of points](../../../glossary/identified-pairs-of-points.md) the space is second countable. So every open set is a union of countably many sets $W^\circ$ with open sets $W\subseteq T$, and it is enough to show that the complement of $W^\circ$ is a countable intersection of open sets.

Let $C_W$ be the set of all points $x_i$ with $y_i\notin W$ and all points $y_i$ with $x_i\notin W$. By the choice of the pairs there are open sets $O_0,O_1,\dots$ in $T$ with $(T\setminus W)\cup C_W=\bigcap_kO_k$. A point of the space belongs to $W^\circ$ if and only if no representative belongs to $(T\setminus W)\cup C_W$. If it does not belong to $W^\circ$, then all of its representatives belong to this set. So the complement of $W^\circ$ is $\bigcap_kO_k^\circ$.

So every closed set of the space is a $G_\delta$ set. The space is countably metacompact, because [spaces whose closed sets are $G_\delta$ sets are countably metacompact](../../../theorems/closed-gdelta-implies-countably-metacompact.md). $\blacksquare$
