---
name: A product with a nonempty discrete second factor is perfectly normal iff the first factor is
kind: transfer
operator: product
clauses:
  - [~arg2.discrete, ~arg1.perfectly-normal, result.perfectly-normal]
  - [~arg2.discrete, ~result.perfectly-normal, arg1.perfectly-normal]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right
lean_proof: "⟨fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.2, fun _ ↦ TopologyByExample.perfectlyNormalSpace_prod_iff_of_discreteTopology_right.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $X \times D$ is [perfectly normal](../properties/perfectly-normal.md) if and only if $X$ is.

## Proof

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is perfectly normal.* We show that $X \times D$ is normal and that its closed sets are $G_\delta$ sets. First, $X \times D$ is normal: for disjoint closed sets $A$ and $B$, choose disjoint open sets $U_d \supseteq A_d$ and $V_d \supseteq B_d$ in $X$ for each $d$; then $\bigcup_d U_d \times \{d\}$ and $\bigcup_d V_d \times \{d\}$ are open sets containing $A$ and $B$, and they are disjoint since the sets $S_d$ are pairwise disjoint. Next, let $F$ be closed in $X \times D$. Each $F_d$ is closed in $X$, so $F_d = \bigcap_{n} G_{d,n}$ for open sets $G_{d,0}, G_{d,1}, \dots$ of $X$. The sets $G_n = \bigcup_d G_{d,n} \times \{d\}$ are open, and $(x, d) \in \bigcap_n G_n$ exactly when $x \in G_{d,n}$ for every $n$, that is, when $x \in F_d$. So $F = \bigcap_n G_n$ is a $G_\delta$ set.

*If $X \times D$ is perfectly normal.* This holds for any nonempty $D$, by the theorem that [if a product is perfectly normal and its second factor is nonempty, its first factor is perfectly normal](product-perfectly-normal-first-factor.md). $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $X \times \emptyset$ is empty, and so perfectly normal, whatever $X$ is.
