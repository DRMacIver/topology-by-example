---
name: The fundamental group is the alternating group on five letters
status: lean
lean: TopologyByExample.BlockAlternating.fundamentalGroup
order: 1
---
## Statement

At each point of $X$ the fundamental group is isomorphic to $A_5$.

## Proof

The [covering space](../aspherical.md) $E$ is
[path connected](../path-connected.md), and every loop contracts
there since its image is compact. The action of $A_5$ is free and
transitive on each fibre. Lifting a loop from a chosen point of a
fibre thus determines a unique group element by its endpoint. Every
element occurs, and two such loops are homotopic relative to their
endpoints exactly when their lifts have the same endpoint, by simple
connectivity upstairs and homotopy lifting. If we traverse the loop
with endpoint $g$ first and the loop with endpoint $h$ second, translating
the second lift by $g$ gives endpoint $gh$. With multiplication in
composition order this identifies the fundamental group with the
opposite group, which inversion identifies with $A_5$. $\blacksquare$
