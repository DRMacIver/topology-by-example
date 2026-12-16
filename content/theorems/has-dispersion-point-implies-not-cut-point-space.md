---
name: 'A space with a dispersion point cannot be a cut-point space'
kind: implication
hypotheses: [has-dispersion-point]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.HasDispersionPoint.not_cutPointSpace
cross_ids:
  pi-base: [T000928]
---
## Statement

A space with a [dispersion point](../properties/has-dispersion-point.md) cannot be a [cut-point space](../properties/cut-point-space.md).

## Proof

Suppose every point is a cut point. Take a dispersion point $p$ and another point $q$, which exists since removing $p$ disconnects the space. Write the complement of $q$ as a separation $A,B$ with $p \in A$.

The set $B \cup \{q\}$ is connected. Indeed, if it split into separated pieces $C,D$ with $q \in C$, then $D \subseteq B$ would be separated from both $A$ and $C$, disconnecting the whole space. Thus the complement of $p$ contains a connected set with at least two points, contradicting total disconnectedness. $\blacksquare$
