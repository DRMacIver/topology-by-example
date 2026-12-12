---
name: Contractible
aliases: []
role: secondary
cross_ids:
  pi-base: P000199
lean: ContractibleSpace X
lean_invariant: TopologyByExample.Homeomorph.contractibleSpace_iff
forms:
  adjective: contractible
  predicate: is contractible
  negation: is not contractible
  plural: are contractible
  plural_negation: are not contractible
---
## Definition

A space $X$ is **contractible** if it is homotopy equivalent to a one-point
space; equivalently, the identity map $\mathrm{id}_X : X \to X$ is homotopic to
a constant map $X \to X$.

In particular, every contractible space is nonempty and
[path connected](path-connected.md), while the empty space is not contractible.
