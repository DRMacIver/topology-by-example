---
name: 'Simultaneous colours on finitely many Cantor embeddings'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.exists_rich
---
## Statement

Let $Z=2^{\mathbb N}$ be the [Cantor set](../spaces/cantor-set/index.md).
Let $\Gamma$ be a nonempty set of colours with $|\Gamma|\le\mathfrak c$,
where $\mathfrak c$ is the cardinality of the continuum.

There is a colouring $\chi:Z\to\Gamma$ with the following property.
For every finite family $\mathcal G$ of topological embeddings
$Z\to Z$ and every $\gamma\in\Gamma$, there is a single $t\in Z$ with
$$
 \chi(g(t))=\gamma\qquad\text{for all }g\in\mathcal G.
$$

## Proof

*Counting the requirements.* The eventually zero sequences form a
countable dense subset of $Z$, since each finite binary word has
an extension by zeroes. Two continuous maps $Z\to Z$ agreeing
on this subset are equal, since their equaliser is closed. As
[$|Z|=\mathfrak c$](../spaces/cantor-set/cardinality-c.md), the
number of embeddings is at most
$\mathfrak c^{\aleph_0}=2^{\aleph_0\cdot\aleph_0}=\mathfrak c$.
The same bound holds for the number of pairs $(\mathcal G,\gamma)$.

*Assigning the colours.* List the pairs in order type at most the
least [ordinal](../glossary/ordinal-and-cofinality.md) of cardinality
$\mathfrak c$. At the stage for $(\mathcal G,\gamma)$, let $B$ be
the set of points already coloured. There have been fewer than
$\mathfrak c$ stages, each colouring only finitely many points,
so $|B|<\mathfrak c$.

For each $g\in\mathcal G$, injectivity gives $|g^{-1}[B]|\le |B|$.
The union of these finitely many preimages has size less than
$\mathfrak c$. Choose $t$ outside it and give all the points $g(t)$
colour $\gamma$. Even if several embeddings agree at $t$, they call
for the same colour. The empty family places no restriction on $t$.

Complete the colouring by assigning any fixed colour in $\Gamma$
to every remaining point. Each earlier choice still witnesses its
requirement. $\blacksquare$

In particular every colour occurs among the extensions of each finite
binary word $p$. Apply the property to the single embedding that
prepends $p$ to its input. Deleting the first $|p|$ bits gives its
continuous inverse on the image.
