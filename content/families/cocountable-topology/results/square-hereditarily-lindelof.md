---
name: The square is hereditarily Lindelöf
status: lean
lean: TopologyByExample.CocountableTopology.square_hereditarilyLindelof
order: 4
---
## Statement

Every subspace of the square of a cocountable topology is Lindelöf.

## Proof

Take a nonempty subset $S$ of the square and cover it by open
sets of the square. Choose a member containing some point of $S$
and a basic open rectangle $V\times W$ around that point inside
the chosen member.

The complements of $V$ and $W$ are countable. Thus the remaining
points of $S$ lie on countably many horizontal and vertical lines.
Each line is a copy of the original space, so its intersection
with $S$ is [Lindelöf](../values/hereditarily-lindelof.md).
Taking a countable subcover on each of those intersections and
adding the original member gives a countable subcover of $S$.
The empty subspace needs no cover members. $\blacksquare$
