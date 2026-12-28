---
value: false
status: lean
lean: TopologyByExample.GolombSheets.not_almostLindelof
---
Take all the sets $O_i$. To cover the even integers, add the inverse
images under $p$ of open neighbourhoods of each even integer whose
closures miss $1$. Such neighbourhoods exist by
[Hausdorff separation](../golomb-space/t2.md). The added sets have
closures disjoint from the fibre over $1$, while $\overline{O_i}$
contains only the $i$th point of that fibre. Thus a selection whose
closures cover $X$ must include every $O_i$. $\blacksquare$
