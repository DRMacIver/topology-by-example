---
value: false
status: lean
lean: TopologyByExample.CopiesCoherence.not_paracompactSpace
---
## Proof

Let $\pi$ project the copies onto the Hofmann–Lawson space $X$.
This projection is continuous and open. Indeed, each basic open set
$\pi^{-1}(U)\setminus F$ projects onto $U$, since only finitely many
copies are deleted. Any two open sets meeting the same fibre intersect,
since both contain all but finitely many points of that fibre.

Suppose the space of copies were paracompact. Pull an open cover of $X$
back along $\pi$, take a locally finite open refinement and project the
refinement to $X$. This gives an open refinement of the original cover.
At any $x\in X$, choose an open neighbourhood $V$ of a copy of $x$
meeting just finitely many members. Any member whose projection meets
$\pi(V)$ must meet $V$, by the fibre observation above. The projected
refinement is therefore locally finite, contradicting
[nonparacompactness of $X$](../hofmann-lawson-space/paracompact.md). $\blacksquare$
