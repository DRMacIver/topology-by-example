---
name: First countable
aliases: [satisfies the first axiom of countability]
cross_ids:
  steen-seebach: first-countable
  pi-base: P000028
  mathlib: FirstCountableTopology
lean: FirstCountableTopology X
---
## Definition

A space $X$ is **first countable** if every point $x \in X$ has a countable
neighbourhood base: a countable family $\mathcal{B}_x$ of neighbourhoods of $x$
such that every neighbourhood of $x$ contains some member of $\mathcal{B}_x$.

Taking interiors, the members of $\mathcal{B}_x$ may be assumed open; taking
finite intersections of an enumeration $B_1, B_2, \dots$, they may be assumed
decreasing, $B_1 \supseteq B_2 \supseteq \cdots$.

## Conventions

- Mathlib states it as: the neighbourhood filter of every point is countably
  generated (`FirstCountableTopology`). This is the same notion.
- *Counterexamples in Topology* (both editions) and π-Base use the same
  definition; the book phrases the local base with open sets, which is
  equivalent.
