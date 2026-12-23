---
name: Second countable
aliases: [satisfies the second axiom of countability, completely separable, perfectly separable]
cross_ids:
  steen-seebach: second-countable
  pi-base: P000027
  mathlib: SecondCountableTopology
lean: SecondCountableTopology X
lean_invariant: TopologyByExample.Homeomorph.secondCountableTopology_iff
references:
  - {source: steen-seebach-2e, locator: "p. 7", note: "definition, and the names \"completely separable\" and \"perfectly separable\""}
  - {source: steen-seebach-2e, locator: "p. 162", note: "prefers the name \"perfectly separable\""}
forms:
  adjective: second countable
  predicate: is second countable
  negation: is not second countable
  plural: are second countable
  plural_negation: are not second countable
---
## Definition

A space $X$ is **second countable** if its topology has a countable base: a
countable family $\mathcal{B}$ of open sets such that every open set is a union
of members of $\mathcal{B}$.

Equivalently, the topology is *generated* by a countable family $\mathcal{S}$ of
subsets of $X$ (it is the coarsest topology containing $\mathcal{S}$). Any
countable base generates the topology; conversely, the finite intersections of
members of a countable generating family $\mathcal{S}$ (including the empty
intersection $X$) form a countable base.

## Motivation

Second countability is the strongest of the classical countability axioms, implying [first countability](first-countable.md), [separability](separable.md), and the Lindelöf property simultaneously. It captures the idea that a topology has only countably many basic building blocks, which makes it a key hypothesis in Urysohn's metrization theorem (every second countable [regular](regular.md) [Hausdorff](t2.md) space is [metrizable](metrizable.md)) and in the definition of manifolds and [Polish](polish.md) spaces. In metrizable spaces, second countability coincides with separability, though in general spaces the two properties diverge.

## Conventions

- Older names for this property are "completely separable" and "perfectly
  separable".
