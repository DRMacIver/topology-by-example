---
property: homogeneous
value: true
status: lean
lean: TopologyByExample.HomogeneousSigma.homogeneous
lean_proof: 'TopologyByExample.HomogeneousSigma.homogeneous X I'
---
Given $u,v\in S(X,I)$, choose for each $a\in X$ a bijection
from $v^{-1}\{a\}$ to $u^{-1}\{a\}$. The
[fibre cardinalities](../results/fibres.md) agree. Together these
bijections give a permutation $\sigma$ of $A$ with $u\circ\sigma=v$.

For every tuple $w\in S(X,I)$ the tuple $w\circ\sigma$ differs from
$v$ only on the inverse image of the countable set where $w$ and $u$
differ. Thus $w\circ\sigma$ has countable support. The same argument
with $v\circ\sigma^{-1}=u$ gives the inverse. Both permutations of
coordinates act continuously, giving a homeomorphism taking $u$ to $v$. $\blacksquare$
