---
name: Every finite complement is connected
status: lean
lean: TopologyByExample.Conj5Complete.isConnected_compl_finite
order: 2
---
## Statement

For every finite subset $F\subseteq X$, the complement $X\setminus F$ is
nonempty and connected.

## Proof

The crossing argument in the [proof of biconnectedness](../biconnected.md)
shows that a binary continuous function on $X\setminus F$ must be constant:
one of the infinitely repeated obstruction pieces avoids the finite deleted
set away from the core. Thus $X\setminus F$ is connected. A nontrivial
connected Hausdorff space is infinite, so this complement is nonempty.
$\blacksquare$
