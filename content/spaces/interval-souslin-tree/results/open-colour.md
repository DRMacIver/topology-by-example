---
name: The open colour projection
status: lean
lean: TopologyByExample.ProjectiveTree.Data.projection
order: 20
---
## Statement

The colour map $q$ is a continuous open surjection onto $[0,1]$.

## Proof

Continuity is part of the definition. Every colour occurs above
every node, since the fibres of $c$ are unbounded and every node has
extensions of every greater countable length. Take a basic neighbourhood of $x$ given by finitely many
bits and a colour neighbourhood $V$. By [finite extension](finite-tests.md),
some higher cone meets every one of the bit requirements
throughout. Thus every colour in $V$ occurs in the given
neighbourhood. $\blacksquare$
