---
name: Finite prescriptions inside open sets
order: 2
status: lean
lean: TopologyByExample.ClopenRefinement.prescriptions
---
## Statement

For an infinite $L$, a *cylinder* prescribes membership in finitely many
$M_m$ and finitely many $T_j$, with one value for each prescribed index.
Every cylinder contains a point of each label in $L$, and every nonempty
open set contains a cylinder.

## Proof

*Realising a label.* Let $F\subseteq M$ be the finite set of triples tested
and $u\in L$ the desired label. Choose a colour $v$ realising the prescribed
values of the $T_j$ by [independence](independent-bits.md). Start with the
positively prescribed members of $F$ and add $(n,u,v)$ with $n$ greater
than the first coordinate of every member of $F$. The added triple is the
unique highest one, so the resulting point has label $u$ and colour $v$.

*Preserving cylinders.* We prove by transfinite induction that every
nonempty open set contains a cylinder involving only $T_i$ whose corresponding
$S_i$ have already been added. Initially, prescriptions of membership in
the $M_m$ form a base. At a limit, each nonempty open set contains a basic
neighbourhood using only finitely many earlier sets $S_i$. This neighbourhood
already occurred at an earlier stage.

At stage $j$ write $A=A_j$ and $B=B_j$. Use the topology just before
adjoining $S_j$ for all interiors and closures. Let $O$ be open in that
topology. It suffices to treat the nonempty intersections of $O$ with
$S_j$ or its complement.

*The positive side.* If $O$ meets $\overline{\operatorname{int}\overline A}$,
then $O\cap\operatorname{int}\overline A$ is nonempty and lies in $S_j$.
It contains an earlier cylinder. Otherwise a point of $O\cap S_j$ must lie
outside $\operatorname{int}\overline B$. Thus $O\setminus\overline B$ is
nonempty. Take an earlier cylinder there and prescribe membership in $T_j$.

*The negative side.* If $O$ meets $X\setminus S_j$, it cannot be contained
in $\overline A$, since then it would lie in $\operatorname{int}\overline A$.
Take an earlier cylinder inside $O\setminus\overline A$ and prescribe
nonmembership in $T_j$.

The earlier cylinders make no prescription at $j$, so both extensions
are valid. This proves the induction and the assertion for the final topology.
$\blacksquare$
