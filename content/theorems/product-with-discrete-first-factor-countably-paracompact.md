---
name: A product with a nonempty discrete first factor is countably paracompact iff the second factor is
kind: transfer
operator: product
clauses:
  - [~arg1.discrete, ~arg2.countably-paracompact, result.countably-paracompact]
  - [~arg1.discrete, ~result.countably-paracompact, arg2.countably-paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left
lean_proof: "⟨fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.2, fun _ ↦ TopologyByExample.countablyParacompactSpace_prod_iff_of_discreteTopology_left.1⟩"
---
## Statement

If $D$ is [discrete](../properties/discrete.md) and nonempty, then $D \times X$ is [countably paracompact](../properties/countably-paracompact.md) if and only if $X$ is.

## Proof

The map $(d, x) \mapsto (x, d)$ is a homeomorphism of $D \times X$ onto $X \times D$, so it suffices to prove the statement for $X \times D$.

For $d \in D$ let $S_d = X \times \{d\}$. Since $\{d\}$ is open and closed in the discrete space $D$, each $S_d$ is open and closed in $X \times D$, and $x \mapsto (x, d)$ is a homeomorphism of $X$ onto $S_d$. The sets $S_d$ are pairwise disjoint and cover $X \times D$. For $W \subseteq X \times D$ and $d \in D$ write $W_d = \{x \in X : (x, d) \in W\}$, so that $W = \bigcup_{d} W_d \times \{d\}$. Then $W$ is open (closed) in $X \times D$ if and only if every $W_d$ is open (closed) in $X$: the sets $A \times \{d\}$ with $A$ open in $X$ form a base of $X \times D$, and the complement of $W$ has the traces $X \setminus W_d$. Since $S_d$ is open and closed, the closure of $W$ meets $S_d$ in the closure of $W \cap S_d$ and the interior of $W$ meets $S_d$ in the interior of $W \cap S_d$, so $(\overline{W})_d = \overline{W_d}$ and $(\operatorname{int} W)_d = \operatorname{int} W_d$.

*If $X$ is countably paracompact.* Let $\mathcal{W}$ be a countable open cover of $X \times D$. For each $d$ the traces $W_d$, $W \in \mathcal{W}$, are a countable open cover of $X$; choose a locally finite open cover $\mathcal{V}_d$ of $X$ refining it. The family of the sets $V \times \{d\}$ with $d \in D$ and $V \in \mathcal{V}_d$ consists of open sets, covers $X \times D$ and refines $\mathcal{W}$, since $V \subseteq W_d$ gives $V \times \{d\} \subseteq W$. It is locally finite: a point $(x, d)$ has the neighbourhood $N \times \{d\}$, where $N$ is a neighbourhood of $x$ meeting only finitely many members of $\mathcal{V}_d$, and this neighbourhood meets only the sets $V \times \{d\}$ for those members, since it lies in $S_d$.

*If $X \times D$ is countably paracompact.* Fix $d_0 \in D$; it exists because $D$ is nonempty. Let $\mathcal{U}$ be a countable open cover of $X$. The sets $U \times D$, $U \in \mathcal{U}$, are a countable open cover of $X \times D$; let $\mathcal{V}$ be a locally finite open cover of $X \times D$ refining it. The traces $V_{d_0}$, $V \in \mathcal{V}$, are open, cover $X$, and refine $\mathcal{U}$, since $V \subseteq U \times D$ gives $V_{d_0} \subseteq U$. They are locally finite: if $N$ is a neighbourhood of $(x, d_0)$ meeting only finitely many members of $\mathcal{V}$, then $N_{d_0}$ is a neighbourhood of $x$ meeting only the traces of those members. $\blacksquare$

The first direction holds for empty $D$ as well; the second needs $D$ nonempty, since $\emptyset \times X$ is empty, and so countably paracompact, whatever $X$ is.
