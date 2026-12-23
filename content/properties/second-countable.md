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

A countable base is a strong countability condition. It implies that the space is [first countable](../theorems/second-countable-implies-first-countable.md), [separable](../theorems/second-countable-implies-separable.md) and [Lindelöf](../theorems/second-countable-implies-lindelof.md), and even [hereditarily separable](../theorems/second-countable-implies-hereditarily-separable.md) and [hereditarily Lindelöf](../theorems/second-countable-implies-hereditarily-lindelof.md). For [metrizable](../theorems/separable-metrizable-implies-second-countable.md) spaces separability is enough to recover it. The [Sorgenfrey line](../spaces/sorgenfrey-line/index.md) is first countable, separable and Lindelöf but not second countable.

## Conventions

- Older names for this property are "completely separable" and "perfectly
  separable".
