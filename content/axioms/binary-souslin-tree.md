---
name: Existence of a normal binary Souslin tree
abbreviation: a normal binary Souslin tree exists
negation: no normal binary Souslin tree exists
consistency: "Existence follows from diamond and hence holds in the constructible universe. Nonexistence follows from the Souslin hypothesis. Both are consistent relative to ZFC."
lean: TopologyByExample.SuslinLine.ExistsBinarySouslinTree
references:
- source: handbook-set-theoretic-topology
  locator: "Chapter 6 (Todorčević), Theorem 6.3, p. 266; the binary-tree convention, p. 267; Theorem 6.6, p. 268; Remarks 6.23(ii), p. 272"
  note: "consistency and the normal binary representation; Theorem 6.6 gives the stronger full Souslin tree under diamond"
---
## Statement

There is a nonempty tree $T$ of binary sequences of length less than $\omega_1$
with the following properties:

- Every initial segment of a node belongs to $T$.
- Both one-letter extensions of each node belong to $T$.
- Every node extends to a node at each higher countable ordinal length.
- Every family of pairwise incomparable nodes is countable.

The order on $T$ is extension of sequences. Here two nodes are incomparable
when neither is an initial segment of the other.
