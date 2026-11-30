---
name: A product with a nonempty discrete first factor is perfectly normal iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.perfectly-normal, result.perfectly-normal]
  - [~arg1.discrete, ~result.perfectly-normal, arg2.perfectly-normal]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_left.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $D \times X$ is [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

The map $(d, x) \mapsto (x, d)$ is a homeomorphism of $D \times X$ onto $X \times D$, so it suffices to prove the statement for $X \times D$.

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the [discrete](../properties/discrete.md) space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the open boxes $A \times \{d\}$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$, and likewise $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is perfectly normal.* We show that $X \times D$ is perfectly normal. First, $X \times D$ is normal: for disjoint closed sets $A$ and $B$, choose disjoint open sets $U_d \supseteq A_d$ and $V_d \supseteq B_d$ in $X$ for each $d$; then $\bigcup_d U_d \times \{d\}$ and $\bigcup_d V_d \times \{d\}$ are disjoint open sets containing $A$ and $B$, since the sets $S_d$ are pairwise disjoint. Next, let $F$ be closed in $X \times D$. Each $F_d$ is closed in $X$, so $F_d = \bigcap_{n} G_{d,n}$ for open sets $G_{d,0}, G_{d,1}, \dots$ of $X$. The sets $G_n = \bigcup_d G_{d,n} \times \{d\}$ are open, and $(x, d) \in \bigcap_n G_n$ exactly when $x \in G_{d,n}$ for every $n$, that is, when $x \in F_d$. So $F = \bigcap_n G_n$ is a $G_\delta$ set.

*If $D \times X$ is perfectly normal.* This holds for any nonempty $D$, by the theorem that [if a product is perfectly normal and its first factor is nonempty, its second factor is perfectly normal](product-perfectly-normal-second-factor.md). $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $\emptyset \times X$ is empty, and so perfectly normal, whatever $X$ is.
