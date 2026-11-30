---
name: A product with a nonempty discrete first factor is extremally disconnected iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.extremally-disconnected, result.extremally-disconnected]
  - [~arg1.discrete, ~result.extremally-disconnected, arg2.extremally-disconnected]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.extremallyDisconnected_prod_iff_of_discreteTopology_left.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $D \times X$ is [extremally disconnected](../properties/extremally-disconnected.md) if and only if $X$ is.

## Proof

The map $(d, x) \mapsto (x, d)$ is a homeomorphism of $D \times X$ onto $X \times D$, so it suffices to prove the statement for $X \times D$.

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is extremally disconnected.* Let $W$ be open in $X \times D$. For each $d$, $(\overline{W})_d = \overline{W_d}$ is the closure of an open subset of $X$, so it is open. Hence $\overline{W}$ is open.

*If $X \times D$ is extremally disconnected.* Fix $d_0 \in D$; it exists because $D$ is nonempty. Let $U$ be open in $X$. Then $U \times \{d_0\}$ is open in $X \times D$, so its closure, whose trace at $d_0$ is $\overline{U}$, is open, and therefore $\overline{U}$ is open. $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $\emptyset \times X$ is empty, and so extremally disconnected, whatever $X$ is.
