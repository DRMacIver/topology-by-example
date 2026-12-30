---
name: Descending chains of opens in scattered spaces
kind: implication
hypotheses: [no-infinite-discrete-subspace, scattered]
conclusion: artinian
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.artinian_of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Artinian](../properties/artinian.md).

## Proof

If some nonempty family of open sets had no minimal member, we could
choose a strictly descending sequence $U_0\supsetneq U_1\supsetneq\cdots$
in that family. Choose $x_n\in U_n\setminus U_{n+1}$ and put
$S=\{x_n:n\in\mathbb N\}$.

The points isolated in $S$ form a discrete subspace $D$, so $D$ is
finite. Each $U_n\cap S$ is nonempty and therefore has an isolated
point by scatteredness. Since $U_n\cap S$ is open in $S$, this point
is isolated in $S$ as well. Thus every $U_n$ meets $D$.

Yet each $x_i$ lies outside $U_n$ for all $n>i$. Since $D$ is finite,
some $U_n$ must miss it, a contradiction. $\blacksquare$
