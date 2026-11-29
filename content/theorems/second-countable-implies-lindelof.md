---
name: Second countable spaces are Lindelöf
kind: implication
hypotheses: [second-countable]
conclusion: lindelof
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000272, T000360, T000364]
  mathlib: SecondCountableTopology.toHereditarilyLindelof
---
## Statement

Every second countable space is Lindelöf.

## Proof

Let $\mathcal{B}$ be a countable base of $X$ and let $\mathcal{U}$ be an open
cover of $X$. Let $\mathcal{B}'$ be the set of those $B \in \mathcal{B}$ that are
contained in at least one member of $\mathcal{U}$, and for each $B \in
\mathcal{B}'$ choose such a member $U_B$. The family $\{U_B : B \in \mathcal{B}'\}$
is a countable subfamily of $\mathcal{U}$. We show that it covers $X$. Let
$x \in X$ and choose $U \in \mathcal{U}$ containing $x$. Since $U$ is a union of
members of $\mathcal{B}$, there is $B \in \mathcal{B}$ with $x \in B \subseteq U$.
Then $B \in \mathcal{B}'$, and $x \in B \subseteq U_B$. $\blacksquare$

Every second countable space is in fact
[hereditarily Lindelöf](../properties/lindelof.md): if $\mathcal{B}$ is a
countable base of $X$ and $A \subseteq X$, the sets $B \cap A$, $B \in \mathcal{B}$,
form a countable base of the subspace $A$, so $A$ is Lindelöf by the theorem.
