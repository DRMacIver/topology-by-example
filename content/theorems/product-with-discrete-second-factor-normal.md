---
name: A product with a nonempty discrete second factor is normal iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.discrete, ~arg1.normal, result.normal]
  - [~arg2.discrete, ~result.normal, arg1.normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right
lean_proof: "⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_right.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $X \times D$ is [normal](../properties/normal.md) if and only if $X$ is.

## Proof

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is normal.* Let $A$ and $B$ be disjoint closed subsets of $X \times D$. For each $d$ the sets $A_d$ and $B_d$ are disjoint and closed in $X$, so there are disjoint open sets $U_d \supseteq A_d$ and $V_d \supseteq B_d$. The sets $U = \bigcup_d U_d \times \{d\}$ and $V = \bigcup_d V_d \times \{d\}$ are open, contain $A$ and $B$, and are disjoint, since $U_d \times \{d\}$ and $V_e \times \{e\}$ lie in the disjoint sets $S_d$ and $S_e$ when $d \ne e$ and are disjoint when $d = e$.

*If $X \times D$ is normal.* This holds for any nonempty $D$, by the theorem that [if a product is normal and its second factor is nonempty, its first factor is normal](product-normal-first-factor.md). $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $X \times \emptyset$ is empty, and so normal, whatever $X$ is.
