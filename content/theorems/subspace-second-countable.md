---
name: Subspaces of second countable spaces are second countable
kind: general
status: lean
lean: TopologicalSpace.Subtype.secondCountableTopology
concerns:
  properties: [second-countable, lindelof]
---
## Statement

Every subspace of a [second countable](../properties/second-countable.md) space
is second countable.

## Proof

Let $\mathcal{B}$ be a countable base of $X$, and let $S \subseteq X$. The sets
$B \cap S$, $B \in \mathcal{B}$, are countably many open sets of $S$. Every open
set of $S$ has the form $U \cap S$ with $U$ open in $X$, and it is the union of
those $B \cap S$ with $B \subseteq U$. $\blacksquare$

Since [second countable spaces are Lindelöf](second-countable-implies-lindelof.md),
every subspace of a second countable space is also Lindelöf.
