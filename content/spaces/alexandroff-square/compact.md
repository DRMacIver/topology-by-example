---
value: true
status: lean
lean: TopologyByExample.AlexandroffSquare.compactSpace
---
## Proof

We show that every ultrafilter $\mathcal{F}$ on $X$ converges. Its image under $(x, y) \mapsto y$
converges, by compactness of $[0, 1]$, to some $y$.

*If $\mathcal{F}$ contains a vertical line $\{x\} \times [0, 1]$*, then $\mathcal{F}$ converges to
$(x, y)$. We check the generating sets containing $(x, y)$: a strip $[0, 1] \times U$ with $y \in U$
lies in $\mathcal{F}$, as its image does; the complement of a vertical line through $x' \ne x$
contains the line through $x$; and if $y \ne x$, the punctured vertical line through $x$ contains
the intersection of the line through $x$ with the strip $[0, 1] \times ([0, 1] \setminus \{x\})$.

*Otherwise* $\mathcal{F}$ contains the complement of every vertical line, and it converges to
$(y, y)$: the strips around height $y$ lie in $\mathcal{F}$, the complements of vertical lines lie
in $\mathcal{F}$, and no punctured vertical line contains $(y, y)$. $\blacksquare$
