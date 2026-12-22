---
value: true
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Upper.finitelyManyOrbits
---
## Proof

For $g\in G$ the map $(x,a)\mapsto(g+x,a)$ is an automorphism of the order, because $(g+x)+(g+y)=x+y$. It is therefore a homeomorphism. Taking $g=x$ sends $(x,a)$ to $(\varnothing,a)$. So every point is in the orbit of one of the four points $(\varnothing,a)$. As every homeomorphism is a [translation](torsion-homeomorphism-group.md) and preserves the level, the orbits are exactly the four levels. $\blacksquare$
