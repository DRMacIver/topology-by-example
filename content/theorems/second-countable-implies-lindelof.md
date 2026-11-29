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

Let $\mathcal{B}$ be a countable base of $X$ and $\mathcal{U}$ an open cover.
Let $\mathcal{B}'$ be the set of $B \in \mathcal{B}$ contained in at least one
member of $\mathcal{U}$, and for each $B \in \mathcal{B}'$ choose such a member
$U_B$. The family $\{U_B : B \in \mathcal{B}'\}$ is countable. It covers $X$:
given $x \in X$, pick $U \in \mathcal{U}$ containing $x$; as $U$ is a union of
members of $\mathcal{B}$, some $B \in \mathcal{B}$ has $x \in B \subseteq U$, so
$B \in \mathcal{B}'$ and $x \in B \subseteq U_B$. $\blacksquare$

In fact every second countable space is hereditarily Lindelöf, since its
subspaces are second countable too.
