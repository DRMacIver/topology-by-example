---
name: Of two disjoint closed sets, one has bounded indices
status: lean
lean: TopologyByExample.FranklinRajagopalanInitial.exists_forall_le_of_disjoint
order: 5
---
## Statement

Let $A, B \subseteq X_1$ be disjoint closed sets. Then there is a countable ordinal
$b$ such that every index in $A$ is at most $b$, or there is a countable ordinal $b$
such that every index in $B$ is at most $b$.

## Proof

Suppose not. Then above every countable ordinal there is an index of $A$ and an index
of $B$. Choose countable indices $c_0 < c_1 < c_2 < \cdots$ with $c_n \in A$ for even
$n$ and $c_n \in B$ for odd $n$. Since
[every countable subset of $\omega_1$ is bounded above](../../omega-one/results/countable-sets-bounded.md),
the $c_n$ have a least upper bound $\lambda < \omega_1$, and $c_n \to \lambda$ in
$\omega_1$. Since [the indices form a closed copy of $\omega_1$](indices-closed-copy-of-omega-one.md),
also $c_n \to \lambda$ in $X_1$. The subsequence $(c_{2k})$ lies in the closed set $A$,
so $\lambda \in A$; likewise $(c_{2k+1})$ gives $\lambda \in B$. This contradicts
$A \cap B = \emptyset$. $\blacksquare$
