---
name: Fixed points on the cocountable coarsening of a continuum
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, ~arg1.connected, result.fixed-point-property]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableAt.fixedPoint_of_preconnected
lean_proof: "fun hc hm h ↦ by let := hc; let := hm; let := h; exact (TopologyByExample.CocountableAt.fixedPoint_of_preconnected (p := Classical.choice))"
---
## Statement

If $X$ is nonempty, [compact](../properties/compact.md),
[connected](../properties/connected.md) and [metrizable](../properties/metrizable.md),
then its [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Let $f$ be a continuous self-map of $\mathcal{C}(X)$. Since $X$ is
metrizable and the identity $X\to\mathcal{C}(X)$ is continuous,
$f$ is also [continuous on $X$](cocountable-coarsening-maps.md).
Take the chosen point $p$ of the nonempty space $X$. If $f(p)=p$,
this gives a fixed point. Otherwise put $q=f(p)$.

Suppose $f(q)\ne q$. Choose disjoint open neighbourhoods $U,V$ of
$q,f(q)$ in $X$, shrinking $U$ to miss $p$. Then $U$ is open in
$\mathcal{C}(X)$ and $f^{-1}(U)$ contains $p$, so its complement is
countable. Thus $f^{-1}(V)$ is a countable open neighbourhood of $q$
in $X$ and misses $p$.

This is impossible. A continuous function $X\to[0,1]$ taking the value
$0$ at $q$ and $1$ off $f^{-1}(V)$ exists by metrizability. By connectedness
it takes every value in $[0,1)$ on the countable set $f^{-1}(V)$.
Consequently $f(q)=q$. $\blacksquare$
