---
name: Second countable
aliases: [satisfies the second axiom of countability, completely separable, perfectly separable]
cross_ids:
  steen-seebach: second-countable
  pi-base: P000027
  mathlib: SecondCountableTopology
lean: SecondCountableTopology X
references:
  - {source: steen-seebach-2e, locator: "p. 7", note: "definition, and the names \"completely separable\" and \"perfectly separable\""}
  - {source: steen-seebach-2e, locator: "p. 162", note: "prefers the name \"perfectly separable\""}
---
## Definition

A space $X$ is **second countable** if its topology has a countable base: a
countable family $\mathcal{B}$ of open sets such that every open set is a union
of members of $\mathcal{B}$.

Equivalently, the topology is *generated* by a countable family of sets: the
finite intersections of a countable generating family form a countable base.

## Conventions

- Older names are "completely separable" and "perfectly separable"; neither
  has anything to do with [separable](separable.md) beyond being implied by it
  in metrizable spaces.
