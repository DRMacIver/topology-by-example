---
property: completely-normal
value: true
status: lean
lean: instance
---
Off $p$ we have a disjoint sum of open metrizable spaces. Hence
separated sets missing $p$ can be separated by disjoint open sets.
If $p\in A$ and $A,B$ are separated, use [regularity](regular.md)
to find an open neighbourhood $U$ of $p$ with $\overline U$ missing $B$.
Separate $A\setminus U$ and $B$ off $p$, intersect the neighbourhood
of $B$ with the complement of $\overline U$, and add $U$ to the
neighbourhood of $A\setminus U$. The other case is symmetric. $\blacksquare$
