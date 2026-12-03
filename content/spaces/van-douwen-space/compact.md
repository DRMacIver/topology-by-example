---
value: true
status: lean
lean: instance
---
For each $A\in\mathcal A$, [all but finitely many points of $A$ lie in
every neighbourhood of $L(A)$](results/convergent-members.md).
Hence $A\cup\{L(A)\}$ is compact: one member of an open cover contains
$L(A)$ and therefore all but finitely many points of $A$, and finitely many
further members cover the remaining points.

If $U$ is nonempty and open, pick a point of $U$ and a basic open
neighbourhood $V \subseteq U$ of that point, formed as a finite intersection
of subbasic open sets $X \setminus (B \cup \{L(A)\})$. Thus
$X \setminus U \subseteq X \setminus V$ is a closed subset of a finite union
of compact sets $A \cup \{L(A)\}$, so $X \setminus U$ is compact. Given an open
cover of $X$, choose a member containing $0$ and cover its compact complement
by finitely many more members. $\blacksquare$
