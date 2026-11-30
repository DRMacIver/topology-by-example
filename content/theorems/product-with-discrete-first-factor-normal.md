---
name: A product with a nonempty discrete first factor is normal iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.normal, result.normal]
  - [~arg1.discrete, ~result.normal, arg2.normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.normalSpace_prod_iff_of_discreteTopology_left.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $D \times X$ is [normal](../properties/normal.md) if and only if $X$ is.

## Proof

The map $(d, x) \mapsto (x, d)$ is a homeomorphism of $D \times X$ onto $X \times D$, so it suffices to prove the statement for $X \times D$.

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is normal.* We show that $X \times D$ is normal. Let $A$ and $B$ be disjoint closed subsets of $X \times D$. For each $d$ the sets $A_d$ and $B_d$ are disjoint and closed in $X$, so there are disjoint open sets $U_d \supseteq A_d$ and $V_d \supseteq B_d$. The sets $U = \bigcup_d U_d \times \{d\}$ and $V = \bigcup_d V_d \times \{d\}$ are open, contain $A$ and $B$, and are disjoint, since $U_d \times \{d\}$ and $V_e \times \{e\}$ lie in the disjoint sets $S_d$ and $S_e$ when $d \ne e$ and are disjoint when $d = e$.

*If $D \times X$ is normal.* This holds for any nonempty $D$, by the theorem that [if a product is normal and its first factor is nonempty, its second factor is normal](product-normal-second-factor.md). $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $\emptyset \times X$ is empty, and so normal, whatever $X$ is.
