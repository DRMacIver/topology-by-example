---
name: 'Deleting small sets from ordinal initial segments'
kind: general
concerns:
  properties: [toronto, t1, p-space, scattered]
status: lean
lean: TopologyByExample.DeletionToronto.toronto
---
## Statement

Let $\mu$ be an infinite cardinal. Put $\nu=\mu^+$ and $\kappa=\nu^+$,
and use the initial ordinals for these cardinals. On $X=\kappa$ give
$x$ the neighbourhood base
$$[0,x]\setminus F,\qquad x\notin F,\quad |F|\leq\mu.$$
The resulting space $X_\mu$ is [Toronto](../properties/toronto.md).

## Proof

The sets displayed are open. If $y$ belongs to one of them, then
$[0,y]\setminus F$ is a neighbourhood of $y$ contained in the same set.
Two basic neighbourhoods of a fixed point contain the one obtained
by taking the union of the two exceptional sets.

Every subset $Y$ of cardinality $\kappa$ has order type $\kappa$.
Indeed, its order type is at most $\kappa$ as a suborder and at least
$\kappa$ by initiality. The induced neighbourhood base on $Y$ uses
the identical rule on the inherited order. Thus the increasing
enumeration of $Y$ is a homeomorphism. $\blacksquare$
