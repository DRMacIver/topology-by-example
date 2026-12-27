---
name: 'Every subspace of a Σ-product of W-spaces is a W-space'
kind: general
concerns: {properties: [w-space]}
status: lean
lean: TopologyByExample.WeakProduct.Games.wSpace_of_countable_support
---
## Statement

Let $b\in\prod_{i\in I}X_i$. The **$\Sigma$-product** about $b$
consists of the tuples differing from $b$ in at most countably
many coordinates, with the subspace topology. If each $X_i$ is
a [$W$-space](../properties/w-space.md), then so is every subspace
$A$ of this $\Sigma$-product.

## Proof

Fix the target $x\in A$. For each $y\in A$ write
$\{i:y_i\ne x_i\}$ as an increasing union of finite sets $T_n(y)$.
This is possible because $x$ and $y$ each differ from $b$ at only
countably many coordinates.

At the start of round $n$, with previous replies $y^0,\dots,y^{n-1}$,
begin a fresh play of the winning strategy at $x_i$ for each
$i\in\bigcup_{j<n}T_n(y^j)$. Continue every earlier play, using
the coordinate replies since its own starting time as its history.
Intersect in $A$ the inverse images of all the current moves.
This is a neighbourhood of $x$ since only finitely many plays
have started.

In each coordinate that ever differs from $x_i$ some complete tail
of the replies follows the winning strategy there. The remaining
coordinates are constant at $x_i$. This gives convergence to $x$
in the product and hence in $A$. $\blacksquare$
