---
name: 'Finite discrete subspaces and chains of specialisations'
kind: implication
hypotheses: [no-infinite-discrete-subspace, t-half]
conclusion: noetherian
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.noetherian_of_tHalf
---
## Statement

A [$T_{1/2}$ space](../properties/t-half.md) with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Suppose $U_0\subsetneq U_1\subsetneq\cdots$ is a sequence of open sets.
Choose $x_n\in U_{n+1}\setminus U_n$. For $i<j$ we have
$x_i\notin\overline{\{x_j\}}$, since $U_{i+1}$ separates them in this
direction. By the infinite Ramsey theorem, pass to a subsequence on which
either $x_j\in\overline{\{x_i\}}$ for every pair $i<j$ of retained
indices, or this never holds.

In the latter case remove from $U_{j+1}$ the closures of the finitely many
earlier retained singletons. This isolates $x_j$ in the subsequence,
giving an infinite discrete subspace. In the former case take three
successive retained points $a,b,c$. The singleton $\{b\}$ is neither
open, since every neighbourhood of $b$ contains $a$, nor closed,
since its closure contains $c$. $\blacksquare$
