---
value: true
status: lean
lean: TopologyByExample.DispersionTail.dimAtMostOne
lean_proof: >-
  by have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ));
  exact TopologyByExample.DispersionTail.dimAtMostOne
---
The base $R$ is the convergent sequence. Every finite open cover of $R$ has a
disjoint open shrinking, since $R$ is countable and normal.

Given a finite open cover $(U_i)$ of the tail, take such a shrinking
$(V_i)$ of its traces on the limit copy of $R$. Let $W_i$ consist of the
points of $U_i$ of the form $\ell(r)$ or $(r,k)$ with $r\in V_i$.
This is open by the neighbourhood rule for limits. The $W_i$ are
pairwise disjoint and cover all limits. For one index $j$ with $p\in U_j$,
add $p$ and all tail points to $W_j$. This adds an open subset of $U_j$,
covers the remaining points and raises the multiplicity to at most two.
$\blacksquare$
