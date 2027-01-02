---
property: homeomorphism-fixed-point-property
value: true
when: [origin-deleted]
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.homeomorphismFixedPointProperty
---
Let $e$ be a homeomorphism of $X=V\setminus\{0\}$. The elements $e(u_i)+u_i$ with $i\in I$ [belong to a finite set](../results/finite-displacements.md). So there are $v\in V$ and an infinite set $A\subseteq I$ with $e(u_i)=v+u_i$ for all $i\in A$. If $v=0$, then $u_i$ is a fixed point for each $i\in A$.

Suppose $v\ne0$. Then $v\in X$. As $e^{-1}(v)\ne0$, there is $j\in I$ with $e^{-1}(v)_j=1$. By Claim 1 in the proof of the result just used, applied to $e^{-1}$ and $v$, we have $e^{-1}(v+u_i)_j=1$ for all but finitely many $i\in I$ with $v+u_i\in X$. For $i\in A\setminus\{j\}$, however,
$e^{-1}(v+u_i)=u_i$ vanishes at $j$. This is a contradiction, since $A$ is infinite. $\blacksquare$
