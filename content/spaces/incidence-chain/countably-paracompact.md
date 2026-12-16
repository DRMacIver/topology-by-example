---
value: false
status: lean
lean: TopologyByExample.IncidenceChain.not_countablyParacompact
---
Let $x_n=(0,n)$ for $n\in\mathbb N$. These vertices form a closed
discrete set, since neighbourhoods at other vertices can avoid all of
them and the ends have neighbourhoods missing height zero.

Cover the space by the open sets obtained by deleting all $x_m$ except
$x_n$, one set for each $n$. In any open refinement covering the space
choose a member $W_n$ containing $x_n$. They must be distinct.
By the [neighbourhood intersection result](results/meeting-neighbourhoods.md)
there is a vertex every neighbourhood of which meets all but finitely
many $W_n$. Hence this refinement is not locally finite. $\blacksquare$
