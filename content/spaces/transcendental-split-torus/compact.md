---
value: true
status: lean
lean: TopologyByExample.TranscendentalSplitTorus.compact
---
Consider an open cover of $X$, and let $z\in T$. There are an $\varepsilon>0$ and two members of the cover that contain $B_\varepsilon(z,+)$ and $B_\varepsilon(z,-)$. By the first fact in the [proof on leaves](results/leaves.md) there is a neighbourhood $N_z$ of $z$ whose points have the form
$w=z+v(s)+u(t)$ with $|s|,|t|<\varepsilon$. If $t\neq0$, then both sides of $w$ belong to one of the sets $B_\varepsilon(z,\pm)$. If $t=0$, then $(w,+)\in B_\varepsilon(z,+)$ and $(w,-)\in B_\varepsilon(z,-)$. So the two members cover both sides of all points of $N_z$. As $T$ is compact, it is covered by finitely many sets
$N_z$, and the corresponding members cover $X$. $\blacksquare$
