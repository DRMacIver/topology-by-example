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

If $\mathcal{B}$ is a countable base of $X$ and $S \subseteq X$, the sets
$B \cap S$, $B \in \mathcal{B}$, are countably many open sets of $S$, and every
open set $U \cap S$ of $S$ ($U$ open in $X$) is the union of those $B \cap S$
with $B \subseteq U$. $\blacksquare$

Since [second countable spaces are Lindelöf](second-countable-implies-lindelof.md),
every subspace of a second countable space is Lindelöf.
