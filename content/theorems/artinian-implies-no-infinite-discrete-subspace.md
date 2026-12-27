---
name: "Discrete subspaces of Artinian spaces"
kind: implication
hypotheses: [artinian]
conclusion: no-infinite-discrete-subspace
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.of_artinian
---
## Statement

Every [Artinian](../properties/artinian.md) space has
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md).

## Proof

Every subspace has a finite dense subset. Indeed, if a subspace
$D$ had none, choose $x_0\in D$ and then $x_{n+1}\in D$ outside the
closure of $\{x_0,\ldots,x_n\}$. The complements of these closures
would form a strictly decreasing sequence of open sets. A dense subset
of a discrete space must contain every point. $\blacksquare$
