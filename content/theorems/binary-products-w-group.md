---
name: 'Countable products of spaces of countably supported binary functions'
kind: general
status: lean
lean: TopologyByExample.PointGames.binary_product
---
## Statement

For each $j$ in a countable set $J$, let $X_j$ be a subspace of a
binary cube $2^I$ consisting of functions with countable support.
Then $\prod_{j\in J}X_j$ [embeds in a topological $W$-group](../properties/embeds-in-w-group.md).

## Proof

Map a tuple to the real function $(j,i)\mapsto x_j(i)$ on $J\times I$.
This is an embedding by the product topology. Its values have countable
support since the union of countably many countable sets is countable.

The real functions of countable support form an additive topological
group with the product subspace topology. To win the
[neighbourhood game](../properties/w-space.md) at a point $p$, list
the support of $p$ and the support of each reply as it is played.
In round $n$ require agreement with $p$ to within $1/(n+1)$ on the
first $n$ entries of every list so far, taking the whole list if
shorter. Only finitely many coordinates are restricted. Any coordinate
ever appearing is tested in every sufficiently late round, and all
other coordinates stay zero. Thus the replies converge to $p$.
$\blacksquare$
