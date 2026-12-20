---
value: false
status: lean
lean: TopologyByExample.HeightSupports.not_metacompact
---
Cover the space by the sets $B(i,0)$ and all isolated singletons.
Given any open refinement, choose a member $V_i$ containing each
$x_i$. The $V_i$ are distinct since no original member contains
two centres. Choose $k_i$ with $B(i,k_i)\subseteq V_i$.

Some $n$ occurs infinitely often among the $k_i$, since otherwise
$\mathbb R$ would be a countable union of finite sets. Choose a
countably infinite set $M$ of indices with $k_i=n$. Then $d_{M,n}$
belongs to $V_i$ for every $i\in M$, so the refinement fails to be
point finite. $\blacksquare$
