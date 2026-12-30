---
name: 'The marked layer of an uncountable power is homogeneous if the marked set and its complement are orbits'
kind: general
concerns:
  properties: [homogeneous, finitely-many-orbits]
status: lean
lean: TopologyByExample.OrderedCantorPairs.Layer.homogeneous
---
## Statement

Let $K$ be a space, let $P\subseteq K$ and let $d\in K\setminus P$.
For an index set $I$, the *marked layer* of $K^I$ is the subspace
$$
L=\{x\in K^I:\{i:x_i\ne d\}\text{ is countable and }
                   \{i:x_i\in P\}\text{ is infinite}\}.
$$
Suppose that the homeomorphisms $h$ of $K$ with $h(P)=P$ act
transitively on $P$ and on $K\setminus P$. If $I$ is uncountable, then
$L$ is [homogeneous](../properties/homogeneous.md).

## Proof

Call $i$ a marked coordinate of $x$ if $x_i\in P$. Given $x,y\in L$, the sets of marked coordinates of $x$ and $y$ are countably infinite, since $d\notin P$, and their complements both have cardinality
$|I|$. Choose a permutation $\sigma$ of $I$ matching these two
partitions, so $x_{\sigma(i)}\in P$ exactly when $y_i\in P$.
For each $i$ choose a homeomorphism $h_i$ preserving $P$ and sending
$x_{\sigma(i)}$ to $y_i$.

The homeomorphism $H(z)_i=h_i(z_{\sigma(i)})$ of $K^I$ preserves
the number of marked coordinates. Outside a countable set both
$x_{\sigma(i)}$ and $y_i$ equal $d$, so $h_i$ fixes $d$.
Thus $H(z)$ differs from $d$ in only countably many coordinates
exactly when $z$ does.
Its restriction to $L$ sends $x$ to $y$. $\blacksquare$
