---
name: A product with a nonempty discrete first factor is completely normal iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.completely-normal, result.completely-normal]
  - [~arg1.discrete, ~result.completely-normal, arg2.completely-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.completelyNormalSpace_prod_iff_of_discreteTopology_left.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $D \times X$ is [completely normal](../properties/completely-normal.md) if and only if $X$ is.

## Proof

The map $(d, x) \mapsto (x, d)$ is a homeomorphism of $D \times X$ onto $X \times D$, so it suffices to prove the statement for $X \times D$.

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is completely normal.* We show that $X \times D$ is completely normal. Let $A, B \subseteq X \times D$ be separated. For each $d$, $\overline{A_d} \cap B_d = (\overline{A})_d \cap B_d = (\overline{A} \cap B)_d = \emptyset$, and likewise $A_d \cap \overline{B_d} = \emptyset$, so $A_d$ and $B_d$ are separated in $X$ and there are disjoint open sets $U_d \supseteq A_d$ and $V_d \supseteq B_d$. The sets $U = \bigcup_d U_d \times \{d\}$ and $V = \bigcup_d V_d \times \{d\}$ are open and contain $A$ and $B$. They are disjoint, since $U_d \times \{d\}$ and $V_e \times \{e\}$ lie in the disjoint sets $S_d$ and $S_e$ when $d \ne e$ and are disjoint when $d = e$.

*If $D \times X$ is completely normal.* This holds for any nonempty $D$, by the theorem that [if a product is completely normal and its first factor is nonempty, its second factor is completely normal](product-completely-normal-second-factor.md). $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $\emptyset \times X$ is empty, and so completely normal, whatever $X$ is.
