---
name: A product with a nonempty discrete first factor is semiregular iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.semiregular, result.semiregular]
  - [~arg1.discrete, ~result.semiregular, arg2.semiregular]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.semiregularSpace_prod_iff_of_discreteTopology_left.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $D \times X$ is [semiregular](../properties/semiregular.md) if and only if $X$ is.

## Proof

The map $(d, x) \mapsto (x, d)$ is a homeomorphism of $D \times X$ onto $X \times D$, so it suffices to prove the statement for $X \times D$.

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is semiregular.* Let $W$ be open in $X \times D$ and $(x, d) \in W$. Then $W_d$ is an open neighbourhood of $x$ in $X$, so it contains a regular open set $R$ with $x \in R$. The set $R \times \{d\}$ is regular open in $X \times D$: its traces are $R$ at $d$ and $\emptyset$ elsewhere, so the traces of the interior of its closure are $\operatorname{int} \overline{R} = R$ at $d$ and $\emptyset$ elsewhere. It contains $(x, d)$ and lies in $W$. So the regular open sets form a base.

*If $X \times D$ is semiregular.* Fix $d_0 \in D$; it exists because $D$ is nonempty. It suffices to show that $S = S_{d_0}$, which is homeomorphic to $X$, is semiregular. Let $V$ be regular open in $X \times D$. Then $V \cap S$ is regular open in $S$: since $S$ is closed, the closure of $V \cap S$ in $S$ is its closure $\overline{V \cap S}$ in $X \times D$, which lies in $S$ and in $\overline{V}$; since $S$ is open, the interior of this set in $S$ is its interior in $X \times D$, which lies in $\operatorname{int} \overline{V} = V$ and in $S$; and it contains the open set $V \cap S$. The regular open sets of $X \times D$ form a base, so the sets $V \cap S$ form a base of $S$. $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $\emptyset \times X$ is empty, and so semiregular, whatever $X$ is.
