---
name: The points outside the copy of Vaughan's space are dense
status: lean
lean: TopologyByExample.ConvexVaughanExtension.dense_compl_range_inc
order: 20
---
## Statement

The set $\{p\in E:p\ne\delta_x\text{ for all }x\in V\}$ is dense in $E$.

## Proof

A point $e\in E$ is an *extreme point* of $E$ if $e=sp+tq$ with $p,q\in E$, $s,t>0$ and $s+t=1$ implies $p=q=e$. Let $x\in V$. We show that $\delta_x$ is an extreme point of $E$. Let $\delta_x=sp+tq$ with $p,q\in E$, $s,t>0$ and $s+t=1$. For each $A\in\mathcal B$ the numbers $p(A)$ and $q(A)$ lie in $[0,1]$, and $sp(A)+tq(A)$ is $0$ or $1$. So $p(A)=q(A)=\delta_x(A)$. Hence $p=q=\delta_x$.

The space $V$ has more than one point, so for each $x\in V$ there is a point $q\in E$ with $q\ne\delta_x$. For $0<t<1$ the point $(1-t)\delta_x+tq$ of $E$ is not an extreme point, so it is not of the form $\delta_y$. These points converge to $\delta_x$ as $t\to0$. $\blacksquare$
