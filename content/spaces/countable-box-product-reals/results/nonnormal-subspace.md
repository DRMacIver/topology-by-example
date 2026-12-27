---
name: A nonnormal subspace from a convergent sequence
status: lean
lean: TopologyByExample.BoxNormality.nonnormal_subspace
references:
  - {source: van-douwen-1975-box-products, locator: "Section 2, pp. 128–129", note: "the product of the irrationals with the box power of a convergent sequence is not normal"}
  - {source: steen-seebach-2e, locator: "Appendix, note 109, pp. 224–225", note: "mentions this subspace"}
---
## Statement

Let $P$ be the irrationals and put
$T=\{0\}\cup\{1/(n+1): n\in\mathbb{N}\}$. Write $B$ for the countable
box power of $T$. The product $P\times B$ is a nonnormal subspace of
the countable box power of the reals.

## Proof

[Split off the first coordinate](first-coordinate-split.md), restrict it
to $P$, and restrict each remaining coordinate to $T$. Intersecting
open boxes with this subspace gives exactly the required topology.

Write $D=T\setminus\{0\}$ and let $A$ consist of the points of $B$ all
of whose coordinates belong to $D$. This is an open box. It cannot be
a union of countably many closed subsets $F_n$ of $B$. Indeed, initially
leave every factor unrestricted. At stage $n$, keep the first $n$
coordinates fixed in $D$ and a neighbourhood of zero in each remaining
coordinate. The point with this prefix and zero tail lies outside $F_n$.
Intersect the current box with an open box about this point missing
$F_n$. Fix coordinate $n$ at a nonzero term in the resulting neighbourhood
of zero. The sequence of fixed terms belongs to $A$ and misses every $F_n$.

In the ordinary product topology $D^{\mathbb N}$ is a copy of
[Baire space](../../baire-space/results/irrationals.md), hence of $P$.
The graph of the resulting bijection $P\to A$ is closed in $P\times B$.
Indeed, the two coordinate maps to the ordinary product $T^{\mathbb N}$,
one given by this bijection and the other by forgetting the box topology,
are continuous, and their equaliser is the graph.

If $P\times B$ were normal, the graph would have an open neighbourhood
$U$ with closure contained in $P\times A$. Choose a countable dense set
$E$ in $P$. For each $x\in A$, the set of $p$ with $(p,x)\in U$ is
open and nonempty, hence meets $E$. Consequently
$$
 A=\bigcup_{p\in E}\{x\in B:(p,x)\in\overline U\},
$$
contrary to the fact that $A$ is not a countable union of closed sets.
$\blacksquare$
