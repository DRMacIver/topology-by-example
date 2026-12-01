---
name: A partition topology is the sum of its indiscrete blocks
kind: general
status: lean
lean: TopologyByExample.PartitionTopology.blockHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Examples 5–7, pp. 43–44'}
---
## Statement

Let $f:X\to I$ be a map of sets. Give $X$ the topology whose open sets are
unions of fibres of $f$. Then $X$ is homeomorphic to the topological sum
$$\coprod_{i\in I} f^{-1}(\{i\}),$$
with each fibre given the indiscrete topology. Empty fibres may be omitted.
Every partition topology has this form, by taking $f$ to send a point to its
block.

## Proof

A point $x\in X$ corresponds to the point $x$ in the summand indexed by $f(x)$.
This gives a bijection. A subset of the sum is open exactly when its
intersection with each summand is open. Since each summand is indiscrete,
that intersection must be either empty or the whole summand. Under the
bijection, this is precisely the condition that a subset of $X$ be a union
of whole fibres. Thus the bijection and its inverse preserve open sets.
$\blacksquare$
