---
property: second-category
when: [all-ends]
value: true
status: lean
lean: TopologyByExample.BranchingSequences.GluedTree.not_isMeagre_univ
lean_proof: "by subst h_all_ends; exact TopologyByExample.BranchingSequences.GluedTree.not_isMeagre_univ"
---
Here $B=T$, and so $L=T$. Let $D\subseteq T$ be the set of all points that belong to no pair. The set $T\setminus D$ is a countable set of ends. The sets $\{x\}$ with $x\in T\setminus D$ are closed and have no interior points, since the points that are not ends are dense in $T$. So $T\setminus D$ is meagre in $T$.

Let $A$ be a nowhere dense subset of the space. We show that $A\cap D$ is nowhere dense in $T$. Let $U$ be the interior of its closure in $T$, and suppose that $U\ne\varnothing$. Then $U^\circ$ is a nonempty open set, since $U$ contains a point of $D$. Let $p\in U^\circ$, and let $W\subseteq T$ be an open set with $p\in W^\circ$. A representative of $p$ belongs to $U\cap W$. So $W$ contains a point of $A\cap D$, and this point belongs to $W^\circ$. Hence $U^\circ$ is contained in the closure of $A$, a contradiction.

If the space were a union of countably many nowhere dense sets, then $T$ would be meagre in itself. This contradicts the Baire category theorem, because $T$ is a nonempty compact Hausdorff space. $\blacksquare$
