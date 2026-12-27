---
property: pytkeev
value: true
status: lean
lean: TopologyByExample.ThinDeletion.full_pytkeev
lean_proof: 'TopologyByExample.ThinDeletion.full_pytkeev h_continuum_bound'
when: [polish, crowded, continuum-bound]
---
Let $x\in\overline A\setminus A$ in the refinement. Use the
infinite intersections of $A$ with members of a countable ordinary
base. To see that these suffice, take a basic neighbourhood
$V\setminus N$ of $x$. The [closure test](../results/closure.md)
says that $V\cap A$ is somewhere dense, since the bound allows all
nowhere dense deletions. Thus $V\cap\operatorname{int}\overline{V\cap A}$
is nonempty, with interior and closure taken in $X$. It contains a
nonempty ordinary basic open set disjoint from $\overline N$. There
$A$ is dense, and hence infinite since $X$ is crowded and Hausdorff. $\blacksquare$
