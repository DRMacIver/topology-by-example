---
name: Second countable spaces are first countable
kind: implication
hypotheses: [second-countable]
conclusion: first-countable
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000270]
  mathlib: TopologicalSpace.SecondCountableTopology.to_firstCountableTopology
---
## Statement

Every second countable space is first countable.

## Proof

Let $\mathcal{B}$ be a countable base of $X$ and let $x \in X$. The family
$\mathcal{B}_x = \{B \in \mathcal{B} : x \in B\}$ is countable and consists of
open neighbourhoods of $x$. We show that it is a neighbourhood base at $x$. Let
$N$ be a neighbourhood of $x$, and choose an open set $U$ with
$x \in U \subseteq N$. Since $U$ is a union of members of $\mathcal{B}$, one of
them, say $B$, contains $x$. Then $B \in \mathcal{B}_x$ and $B \subseteq N$.
$\blacksquare$
