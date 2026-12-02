---
name: First countability
status: lean
lean: TopologyByExample.SuslinLine.firstCountableTopology
axioms:
- binary-souslin-tree
---
## Statement

The space $S$ is first countable.

## Proof

Fix $p\in S$. Choose a maximal disjoint family of open intervals $(l,r)$
with $l<r<p$. This family is countable, and its right endpoints are cofinal
below $p$. The dual argument gives a countable coinitial family above $p$.
Intervals formed from these endpoints give a countable neighbourhood basis
at $p$. $\blacksquare$
