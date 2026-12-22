---
name: "Michael line times the irrationals"
aliases: ["Michael's product topology"]
cross_ids:
  steen-seebach: [85]
  pi-base: S000077
construction:
  operator: product
  args: [michael-line, baire-space]
references:
  - {source: engelking, locator: "Example 5.1.32, p. 309", note: "with the space of irrational numbers as the second factor"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 9 (Burke), Example 6.4(i), p. 391"}
  - {source: engelking, locator: "Exercise 4.3.G, p. 279", note: "the space of irrational numbers is homeomorphic to the Baire space"}
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace)"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.MichaelLineTimesIrrationals.not_normalSpace)"}
lean:
  type: "TopologyByExample.MichaelLine × (ℕ → ℕ)"
  module: TopologyByExample.Spaces.MichaelLineTimesIrrationals
forms:
  subject: the product of the Michael line and the irrationals
---
## Definition

Let $M$ be the [Michael line](../michael-line/index.md): the real line in which
every irrational number is an isolated point and every rational number keeps its
Euclidean neighbourhoods. Let $\mathbb{N}^{\mathbb{N}}$ be the
[Baire space](../baire-space/index.md), the set of sequences of natural numbers
with the product topology of the discrete topology on $\mathbb{N}$. For
$f \in \mathbb{N}^{\mathbb{N}}$ and $n \in \mathbb{N}$ write
$$N(f, n) = \{g \in \mathbb{N}^{\mathbb{N}} : g(i) = f(i) \text{ for } i < n\};$$
these sets are open, and the sets $N(f, n)$, $n \in \mathbb{N}$, form a
neighbourhood base at $f$.

The space is the product $M \times \mathbb{N}^{\mathbb{N}}$. A point $(x, f)$
with $x$ irrational has the neighbourhood base $\{x\} \times N(f, n)$,
$n \in \mathbb{N}$; a point $(q, f)$ with $q$ rational has the neighbourhood
base $(q - 1/k, q + 1/k) \times N(f, n)$, $k \ge 1$, $n \in \mathbb{N}$.

The space of irrational numbers, with the subspace topology of the real line, is
homeomorphic to $\mathbb{N}^{\mathbb{N}}$ by a classical theorem of Baire, so the space is
Michael's product of $M$ with the irrational numbers.

## Description

The Michael line is [paracompact](../michael-line/paracompact.md) and the Baire
space is metrizable, yet their product is [not normal](normal.md), and not even
[countably paracompact](countably-paracompact.md). Both failures come from
[a Baire category lemma](results/baire-category-lemma.md) about the closed set
of rational points $\mathbb{Q} \times \mathbb{N}^{\mathbb{N}}$ and the graph of
[a continuous map from $\mathbb{N}^{\mathbb{N}}$ to the irrational numbers](results/engel-series.md).
The product is a [Baire space](baire.md).
