---
name: 'Two rigid colours'
order: 16
status: lean
lean: TopologyByExample.CDHBernstein.rigid_partition
---
## Statement

Every nonempty Polish space $V$ without isolated points admits a partition
into two [rigid](../../../properties/rigid.md) Bernstein sets.

## Proof

Choose $X$ by the [separation of pairs](separate-pairs.md).
Suppose one colour $Z$ had a nonidentity homeomorphism $h$.
The closure $R$ of its graph in $V^2$ has [$P(R)$ ample](moved.md),
so take $(x,y)\in P(R)$ with $x\in X$ and $y\notin X$.

If $Z=X$, then $(x,h(x))\in R$ forces $y=h(x)\in X$.
If $Z=V\setminus X$, then $(h^{-1}(y),y)\in R$ forces
$x=h^{-1}(y)\notin X$. Each case is impossible. $\blacksquare$
