---
value: true
status: lean
lean: TopologyByExample.NaturalsContinuumPower.separableSpace
---
The space $C(I,\mathbb R)$ with the compact-open topology is [separable](../../theorems/continuous-map-second-countable-separable.md). Choose a countable dense set $D$ in it. For each $f\in D$, define $q_f(t)=\max(0,\lfloor f(t)\rfloor)$. These functions form a countable dense subset of $\mathbb N^I$.

Indeed, consider a cylinder prescribing $q(t_j)=n_j$ at finitely many distinct points. The assignment $t_j\mapsto n_j+1/2$ extends continuously to $I$ by the Tietze extension theorem. The conditions $n_j<f(t_j)<n_j+1$ define a nonempty open subset of $C(I,\mathbb R)$, so some $f\in D$ satisfies them. Its quantization belongs to the prescribed cylinder. $\blacksquare$
