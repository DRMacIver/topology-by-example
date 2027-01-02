---
property: torsion-homeomorphism-group
value: true
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.torsionHomeomorphismGroup
---
Let $e$ be a homeomorphism. The elements $e(x)+x$ with $x\in X$ [form a finite set](../results/finite-displacements.md). They generate a finite subgroup $W$ of $V$, because $v+v=0$ for all $v\in V$. For every $x\in X$ the map $e$ takes the finite set $X\cap(x+W)$ into itself, since
$e(y)\in y+W$ for all $y$. Being injective, it permutes this set, which has at most $|W|$ elements. So $e^{|W|!}$ is the identity. $\blacksquare$
