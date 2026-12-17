---
name: Bernstein sequence space
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.BernsteinSequence
  module: TopologyByExample.Spaces.BernsteinSequence
forms:
  subject: the Bernstein sequence space
---
## Definition

Let $B$ be a Bernstein set in $\mathbb R$, so that both $B$ and its complement
meet every uncountable closed set in $\mathbb R$. Choose a countable dense
subset $D$ of $B$ in its Euclidean topology. For each $x\in B\setminus D$
fix a sequence in $D$ converging to $x$ in $\mathbb R$.

Give $B\cup\{p\}$ the following topology. Isolate the points of $D$.
At each $x\in B\setminus D$ use the tails of its sequence together with $x$
as basic neighbourhoods. At the added point $p$ use the same neighbourhood
base as in the [Bernstein–Fort space](../bernstein-fort/index.md), consisting
of the complements of subsets of $B$ closed in $\mathbb R$.
