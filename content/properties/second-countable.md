---
name: Second countable
aliases: [satisfies the second axiom of countability, completely separable, perfectly separable]
cross_ids:
  steen-seebach: second-countable
  pi-base: P000027
  mathlib: SecondCountableTopology
lean: SecondCountableTopology X
---
## Definition

A space $X$ is **second countable** if its topology has a countable base: a
countable family $\mathcal{B}$ of open sets such that every open set is a union
of members of $\mathcal{B}$.

## Conventions

- Mathlib's `SecondCountableTopology` asks instead that the topology be
  *generated* by a countable family of sets. This is equivalent: the finite
  intersections of a countable generating family form a countable base.
- *Counterexamples in Topology* and π-Base use the same definition. The book
  lists the older names "completely separable" and (in Part III of the second
  edition) "perfectly separable"; neither has anything to do with
  [separable](separable.md) beyond being implied by it in metrizable spaces.
