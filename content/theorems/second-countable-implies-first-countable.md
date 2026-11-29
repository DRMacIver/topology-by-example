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

Let $\mathcal{B}$ be a countable base of $X$ and $x \in X$. The family
$\mathcal{B}_x = \{B \in \mathcal{B} : x \in B\}$ is countable and consists of
open neighbourhoods of $x$. If $N$ is a neighbourhood of $x$, it contains an
open $U \ni x$, and $U$ is a union of members of $\mathcal{B}$, one of which
contains $x$; that member lies in $\mathcal{B}_x$ and in $N$. So
$\mathcal{B}_x$ is a countable neighbourhood base at $x$. $\blacksquare$
