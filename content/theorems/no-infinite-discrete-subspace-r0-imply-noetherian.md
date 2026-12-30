---
name: Increasing chains of opens in R₀ spaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, r0]
conclusion: noetherian
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.noetherian_of_r0
---
## Statement

Every [R₀](../properties/r0.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Suppose $U_0\subsetneq U_1\subsetneq\cdots$ is a strictly increasing
sequence of open sets. Choose $x_n\in U_{n+1}\setminus U_n$.
For $i<n$ the set $U_n$ contains $x_i$, so by the
[R₀ property](../properties/r0.md) it contains $\overline{\{x_i\}}$.
Consequently
$$
U_{n+1}\setminus\bigcup_{i<n}\overline{\{x_i\}}
$$
is an open neighbourhood of $x_n$. It misses all earlier points by
construction and all later points since these lie outside $U_{n+1}$.
The chosen points form an infinite discrete subspace, a contradiction.
$\blacksquare$
