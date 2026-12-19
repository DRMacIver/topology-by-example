---
name: Isolated duplicates of the Hofmann–Lawson space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.IsolatedDuplicates.Space
  module: TopologyByExample.Spaces.IsolatedDuplicates
forms:
  subject: the space of isolated duplicates of the Hofmann–Lawson space
---
## Definition

Let $X$ be the [Hofmann–Lawson space](../hofmann-lawson-space/index.md).
For each $x\in X$ add isolated points $d(x,n)$ indexed by
$n\in\mathbb N$. At $x$ use the neighbourhood base
$$
B(U,F)=U\cup\{d(y,n):y\in U,\ (y,n)\notin F\},
$$
where $U$ ranges over open neighbourhoods of $x$ in $X$ and $F$
over finite subsets of $X\times\mathbb N$. Intersecting two such
sets amounts to intersecting their open sets and uniting their
finite exceptions.

## Description

Every omitted base point has isolated copies outside the closure
of $B(U,F)$ in each of its neighbourhoods. This makes the enlarged
space [semiregular](semiregular.md). The finite exceptions allow
[core-compactness](core-compact.md) to pass to the enlarged space,
which still [fails weak local compactness](weakly-locally-compact.md).
