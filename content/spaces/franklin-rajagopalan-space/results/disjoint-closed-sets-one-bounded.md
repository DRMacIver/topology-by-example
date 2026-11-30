---
name: Of two disjoint closed sets, one has bounded indices
status: lean
lean: TopologyByExample.FranklinRajagopalan.exists_forall_le_of_disjoint
order: 8
---
## Statement

Let $A, B \subseteq X$ be disjoint closed sets. Then there is an index $\alpha$
such that every index in $A$ is at most $\alpha$, or there is an index $\alpha$
such that every index in $B$ is at most $\alpha$.

## Proof

Suppose not. Then above every index there is an index of $A$ and an index of
$B$. Choose indices $c_0 < c_1 < c_2 < \cdots$ with $c_n \in A$ for even $n$ and
$c_n \in B$ for odd $n$. By the theorem that
[every countable set of indices of a tower is bounded](../../../theorems/tower-countable-sets-bounded.md),
the set $\{c_n\}$ has an upper bound in $\tau$, and so, $\tau$ being well ordered,
a least upper bound $\lambda$. Then $c_n \to \lambda$: for a basic neighbourhood
$B(\gamma, \lambda, F)$ of $\lambda$, the element $\gamma < \lambda$ is not an
upper bound of the $c_n$, so $\gamma < c_{n_0}$ for some $n_0$, and
$\gamma < c_n \le \lambda$ for every $n \ge n_0$.

The subsequence $(c_{2k})$ lies in the closed set $A$ and converges to $\lambda$,
so $\lambda \in A$; likewise $(c_{2k+1})$ shows that $\lambda \in B$. This
contradicts $A \cap B = \emptyset$. $\blacksquare$
