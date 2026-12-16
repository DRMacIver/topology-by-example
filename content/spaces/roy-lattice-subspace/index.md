---
name: "Roy's lattice subspace"
aliases: []
cross_ids:
  steen-seebach: [127]
  pi-base: S000124
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.RoyLattice.Point
  module: TopologyByExample.Spaces.General.Bundle08
forms:
  subject: "Roy's lattice subspace"
references:
  - {source: steen-seebach-2e, locator: 'Examples 126–127, pp. 143–145'}
  - {source: tzannes-1994-roy, locator: 'p. 556', note: 'Positive levels and the neighbourhoods at the lowest line.'}
  - {source: pi-base, locator: S000124, note: 'Identifies this space with book Example 127 and refers to S000123 for the ambient topology.'}
---
## Definition

Remove the ideal point $\omega$ from [Roy's lattice space](../roy-lattice-space/index.md)
and give the remaining set the subspace topology. Concretely, fix pairwise
disjoint dense subsets $C_1, C_2, \dots$ of $\mathbb{Q}$. The underlying set
consists of all pairs $(r, i)$ with $i \ge 1$ an integer and $r \in C_i$; the
subset $C_i \times \{i\}$ is called line $i$, and $r$ is the horizontal
coordinate of $(r, i)$. For an open interval $(a, b)$ in $\mathbb{Q}$
containing $r$, a basic neighbourhood of $(r, i)$ consists of all points
$(s, j)$ with $s \in (a, b)$ on line $j = i$ alone when $i$ is even, and on
line $i$ together with its adjacent positive lines ($j \in \{i - 1, i, i + 1\}$
with $j \ge 1$) when $i$ is odd. In particular, at line $1$ a basic
neighbourhood meets lines $1$ and $2$.

## Description

The space is [countable](countable.md), [first countable](first-countable.md)
and has [no isolated points](has-isolated-point.md). Projecting to the
horizontal coordinate makes it [submetrizable](submetrizable.md),
[totally separated](totally-separated.md) and
[not pseudocompact](pseudocompact.md), while the interaction between
neighbourhoods on lines $1$ and $2$ shows that it is
[not semiregular](semiregular.md).
