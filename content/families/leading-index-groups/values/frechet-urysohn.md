---
property: frechet-urysohn
value: true
when: [frechet-labels]
status: lean
lean: TopologyByExample.Alpha.Leading.frechet
lean_proof: 'TopologyByExample.Alpha.Leading.frechet h_frechet_labels e'
---
Let $a\in\overline S$. On $S\cap N(a,X)$ read the label of the step
from $a$, assigning $a$ itself the label $r$. These labels have $r$
in their closure, since $S$ meets every $N(a,U)$.
Choose a sequence of these labels converging to $r$ and lift each
term to one point of $S\cap N(a,X)$ with the given label. The lifted
sequence is eventually in each $N(a,U)$ and hence converges to $a$. $\blacksquare$
