---
name: 'Homogeneity from a partition into two transitive parts'
kind: general
concerns:
  properties: [homogeneous, finitely-many-orbits]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Layer.homogeneous
---
## Statement

Let $K$ have a marked subset $P$ and a point $d\in K\setminus P$.
Suppose the homeomorphisms preserving $P$ as a set act transitively
on $P$ and on its complement. For an uncountable index set $I$, put
$$
L=\{x\in K^I:\{i:x_i\ne d\}\text{ is countable and }
                   \{i:x_i\in P\}\text{ is infinite}\}.
$$
Then $L$ is [homogeneous](../properties/homogeneous.md).

## Proof

Given $x,y\in L$, the sets of marked coordinates of $x$ and $y$
are countably infinite, and their complements both have cardinality
$|I|$. Choose a permutation $\sigma$ of $I$ matching these two
partitions, so $x_{\sigma(i)}\in P$ exactly when $y_i\in P$.
For each $i$ choose a homeomorphism $h_i$ preserving $P$ and sending
$x_{\sigma(i)}$ to $y_i$.

The product homeomorphism $H(z)_i=h_i(z_{\sigma(i)})$ preserves
the number of marked entries. Outside a countable set both
$x_{\sigma(i)}$ and $y_i$ equal $d$, so $h_i$ fixes $d$.
Thus $H$ and its inverse preserve countable support.
Its restriction to $L$ sends $x$ to $y$. $\blacksquare$
