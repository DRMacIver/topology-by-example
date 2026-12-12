---
name: Every Alexandroff duplicate is Baire
kind: transfer
operator: alexandroff-duplicate
clauses:
  - [result.baire]
status: lean
lean: TopologyByExample.AlexandroffDuplicate.baireSpace
---
## Statement

Every [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[Baire](../properties/baire.md).

## Proof

Every nonempty open set $W$ contains a finite nonempty open set.
If $W$ meets the outer copy we can take an outer singleton. Otherwise
choose a basic neighbourhood $B(U,F)\subseteq W$ of an inner point.
Since it contains no outer points we have $U\subseteq F$, so it is finite.

Thus $W$ contains a minimal nonempty open set $A$. Every dense open set
meets $A$ in a nonempty open subset and hence contains $A$. In particular,
every countable intersection of dense open sets meets $W$. $\blacksquare$
