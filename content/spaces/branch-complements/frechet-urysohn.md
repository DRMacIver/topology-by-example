---
value: true
status: lean
lean: TopologyByExample.BranchComplements.frechet
---
Let $x\in\overline{A}$. If $x\in A$, take the constant sequence at $x$.
Otherwise infinitely many of the sets $D(x,\alpha)$ meet $A$. Indeed,
each point of $A$ first differs from $x$ somewhere, so if only finitely
many of these sets met $A$, the complement of their union would be a
neighbourhood of $x$ disjoint from $A$.

Choose pairwise distinct $\alpha_n$ with $D(x,\alpha_n)$ meeting $A$
and choose $y_n\in A\cap D(x,\alpha_n)$. Each basic neighbourhood of
$x$ excludes just finitely many of the disjoint sets $D(x,\alpha)$,
so it contains all but finitely many $y_n$. Thus $y_n\to x$.
$\blacksquare$

The space is therefore [sequential](../../theorems/frechet-urysohn-implies-sequential.md),
hence [pseudoradial](../../theorems/sequential-implies-pseudoradial.md)
and of [countable tightness](../../theorems/sequential-implies-countable-tightness.md).
