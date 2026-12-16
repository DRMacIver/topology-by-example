---
name: Locally countable P-spaces are Alexandrov
kind: implication
hypotheses: [locally-countable, p-space]
conclusion: alexandrov
status: lean
lean: TopologyByExample.LocallyCountableSpace.alexandrovDiscrete
cross_ids:
  pi-base: [T000894]
---
## Statement

Every [locally countable](../properties/locally-countable.md)
[P-space](../properties/p-space.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let $x$ belong to an intersection $A$ of open sets. Choose a countable
neighbourhood $U$ of $x$. For each $y \in U \setminus A$ choose one of the
open sets defining $A$ that omits $y$. The intersection of these countably
many sets is open by the P-space property and contains $x$. Its intersection
with $U$ is a neighbourhood of $x$ contained in $A$. Thus $A$ is open.
$\blacksquare$
