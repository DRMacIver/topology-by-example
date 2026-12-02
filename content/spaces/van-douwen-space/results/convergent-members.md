---
name: Convergence along almost-disjoint family members
status: lean
lean: TopologyByExample.VanDouwen.tendsto_member
---
## Statement

For every $A\in\mathcal A$, all but finitely many points of $A$ lie in
every neighbourhood of $L(A)$.

## Proof

Consider a subbasic open neighbourhood
$X\setminus(B\cup\{L(C)\})$ of $L(A)$, where $B\subseteq C\in\mathcal A$.
It excludes $L(C)$, so $L(C)\ne L(A)$ and therefore $C\ne A$.
Almost disjointness makes $A\cap C$ finite, and adjoining the single
point $L(C)$ still excludes only finitely many points of $A$.
The same holds for finite intersections of these neighbourhoods, which
form a local base. $\blacksquare$
