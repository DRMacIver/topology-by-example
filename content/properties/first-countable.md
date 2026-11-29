---
name: First countable
aliases: [satisfies the first axiom of countability]
cross_ids:
  steen-seebach: first-countable
  pi-base: P000028
  mathlib: FirstCountableTopology
lean: FirstCountableTopology X
references:
  - {source: steen-seebach-2e, locator: "p. 7", note: "definition, with a local base of open sets"}
---
## Definition

A space $X$ is **first countable** if every point $x \in X$ has a countable
neighbourhood base: a countable family $\mathcal{B}_x$ of neighbourhoods of $x$
such that every neighbourhood of $x$ contains some member of $\mathcal{B}_x$.

Taking interiors, the members of $\mathcal{B}_x$ may be assumed open; taking
finite intersections of an enumeration $B_1, B_2, \dots$, they may be assumed
decreasing, $B_1 \supseteq B_2 \supseteq \cdots$.

Equivalently, the neighbourhood filter of every point is countably generated.

## Conventions

- Some authors phrase the definition with a countable local base of open sets,
  which is equivalent.
