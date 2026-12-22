---
name: Locally finite covers for diagonal neighbourhoods in proximal spaces
kind: general
concerns: {properties: [proximal, strongly-collectionwise-normal]}
status: lean
lean: TopologyByExample.ProximalSpace.diagonal_cover
---
## Statement

Let $R$ be a neighbourhood of the diagonal in $X\times X$, where
$X$ is [proximal](../properties/proximal.md). There is a locally finite
open cover $\mathcal U$ of $X$ with $U\times U\subseteq R$ for all
$U\in\mathcal U$.

## Proof

Run a winning entourage strategy on two plays at once. The first
play uses the points $x_0,x_1,x_2,\ldots$ of a sequence of pairs
$(x_n,y_n)$. The second uses $x_0,y_1,x_2,y_3,\ldots$, agreeing in
the even rounds.

Start a tree with $X$ and the empty history of pairs. At a node with
open set $U$ and a history of length $n$, intersect the two prescribed
entourages to get $D$. Take a
[locally finite open cover](entourage-locally-finite-cover.md) by
sets $V$ with $\overline V\times\overline V\subseteq D$.
Use the sets $U\cap V$ as children. Stop at each child whose square
lies in $R$. Otherwise append a pair $(x_n,y_n)$ from its square
outside $R$ and continue there.

As in the [discrete-family argument](proximal-implies-collectionwise-normal.md),
if the terminal sets fail to cover $z$ or fail to be locally finite
there, we obtain an infinite branch with $z$ in every child closure.
Indeed, failure to cover passes to a child containing $z$, and only
finitely many children meet some neighbourhood of $z$. If their
terminal families were all locally finite at $z$, the terminal family
of the parent would be locally finite there too.

Along this branch both plays are legal and $z$ lies in all their
entourage balls, since the current and next pair lie in the current
child square. Both plays therefore converge. The common even subsequence
forces their limits to be topologically indistinguishable by regularity.
Consequently they converge to a common point $p$.
Choose an open neighbourhood $W$ of $p$ with $W\times W\subseteq R$.
At all sufficiently large odd $n$, both $x_n$ and $y_n$ lie in $W$,
contrary to their choice. $\blacksquare$
