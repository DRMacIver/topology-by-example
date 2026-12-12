---
property: noetherian
value: true
status: lean
lean: TopologyByExample.Spaces.Incidence.noetherian
---
It suffices to show that every subset $A$ is compact. First suppose
$A$ lies in a block. For $A$ nonempty, any open set meeting $A$
leaves only finitely many points of $A$ uncovered.

In general, take an open cover of a nonempty $A$ and choose a member
meeting $A$. The remainder of $A$ lies in finitely many blocks together
with finitely many points. It is therefore a finite union of compact sets
by the first case, so finitely many further members suffice. $\blacksquare$
