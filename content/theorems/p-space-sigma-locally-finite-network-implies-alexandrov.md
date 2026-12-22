---
name: P-spaces with a σ-locally finite network are Alexandrov
kind: implication
hypotheses: [p-space, sigma-locally-finite-network]
conclusion: alexandrov
status: lean
lean: TopologyByExample.NetworkSeparation.alexandrov
---
## Statement

Every [P-space](../properties/p-space.md) with a
[σ-locally finite network](../properties/sigma-locally-finite-network.md)
is [Alexandrov](../properties/alexandrov.md).

## Proof

Take any intersection $S$ of open sets and any $x\in S$. For each
locally finite family in the network choose an open neighbourhood of $x$
meeting only finitely many members of that family. Their countable
intersection $T$ is open and meets only countably many network members.

For every network member meeting $T$ and failing to lie in $S$, select
one of the original open sets that does not contain this member.
Intersect $T$ with all the selected open sets. This gives an open
neighbourhood $H$ of $x$. Every $y\in H$ belongs to a network member
contained in $H$. Such a member meets $T$ and lies in all the selected
sets, so it lies in $S$. Thus $x\in H\subseteq S$, proving $S$ open. $\blacksquare$
