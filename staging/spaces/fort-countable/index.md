---
name: Fort space on a countably infinite set
aliases: [countable Fort space, 'one-point compactification of $\mathbb{N}$', 'convergent sequence with its limit']
family: fort-spaces
hypothesis: [countable, infinite]
hypothesis_phrase: "$X$ is countably infinite"
order: 1
witness: {X: "ℕ"}
example: "the natural numbers $\\mathbb{N}$"
cross_ids:
  steen-seebach: [23]
  pi-base: S000020
construction: base
lean:
  module: TopologyByExample.Wip.FortSpaces
forms:
  subject: the countable Fort space
---
## Definition

The Fort space on $X \cup \{\infty\}$ for a countably infinite set $X$: every subset
of $X$ is open, and a set containing $\infty$ is open when its complement is finite.
Any bijection between two countably infinite sets extends to a homeomorphism of their
Fort spaces, so every such space is homeomorphic to the Fort space on
$\mathbb{N} \cup \{\infty\}$.

## Description

This is the space of a convergent sequence together with its limit: the points of $X$,
enumerated, form a sequence converging to $\infty$. It is
[the ordinal space $\omega + 1$](../../families/fort-spaces/results/omega-plus-one.md),
so it is also the closed ordinal space at $\alpha = \omega + 1$ in the family of
countable ordinal spaces.
