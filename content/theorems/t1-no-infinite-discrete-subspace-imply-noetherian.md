---
name: "Discrete subspaces and increasing chains of open sets"
kind: implication
hypotheses: [t1, no-infinite-discrete-subspace]
conclusion: noetherian
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.noetherian
---
## Statement

A [T₁ space](../properties/t1.md) with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Otherwise there is a strictly increasing sequence of open sets
$U_0\subsetneq U_1\subsetneq\cdots$. Choose $x_n\in U_{n+1}\setminus U_n$.
All the points are distinct. The neighbourhood
$U_{n+1}\setminus\{x_0,\ldots,x_{n-1}\}$ of $x_n$ is open by the T₁
condition and contains no other chosen point. The chosen points form an
infinite discrete subspace. $\blacksquare$
