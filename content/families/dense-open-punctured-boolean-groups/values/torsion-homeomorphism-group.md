---
property: torsion-homeomorphism-group
value: true
when: [nonempty-deletion]
status: lean
lean: TopologyByExample.PeriodicBooleanGroup.PuncturedDenseOpen.torsionHomeomorphismGroup
---
Let $e$ be a homeomorphism of the space. It is [a homeomorphism of the group topology](../results/homeomorphisms.md), and so $e(y)-y$ [takes only finitely many values](../results/finite-displacements.md). They generate a finite subgroup $E$ of $X$, as $x+x=0$ for all $x\in X$. For every $y\in Y$ the map $e$ takes the finite set $Y\cap(y+E)$ into itself. Being
injective, it permutes this set, which has at most $|E|$ elements. So $e^{|E|!}$ is the identity. $\blacksquare$
