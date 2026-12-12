---
name: Alexandroff duplicate of the Cantor set
aliases: ['Alexandroff double of the Cantor set']
construction:
  operator: alexandroff-duplicate
  args: [cantor-set]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.AlexandroffDuplicateCantor.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.AlexandroffDuplicateCantor.nontrivial
lean:
  type: TopologyByExample.AlexandroffDuplicateCantor.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
forms:
  subject: the Alexandroff duplicate of the Cantor set
---
## Definition

Let $C = \{0, 1\}^{\mathbb{N}}$ be the [Cantor set](../cantor-set/index.md). The **Alexandroff duplicate of the Cantor set** is the product set $X = C \times \{0, 1\}$ equipped with the topology in which every point $(x, 1)$ is isolated, while a basic open neighbourhood of $(x, 0)$ has the form $(U \times \{0, 1\}) \setminus F$ where $U \subseteq C$ is an open neighbourhood of $x$ in $C$ and $F \subseteq C \times \{1\}$ is finite (equivalently, $(U \times \{0, 1\}) \setminus \{(x, 1)\}$).

## Description

The Alexandroff duplicate of the Cantor set is [first countable](first-countable.md), [zero-dimensional](zero-dimensional.md), [Eberlein compact](eberlein-compact.md), and [hereditarily paracompact](hereditarily-paracompact.md). Because the isolated layer $C \times \{1\}$ has cardinality $\mathfrak{c}$, it does [not satisfy the countable chain condition](countable-chain-condition.md), and it is [not linearly orderable](linearly-orderable.md).
