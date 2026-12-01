---
name: Complete and incomplete metrics with the same discrete topology
status: lean
lean: TopologyByExample.BookIllustrations.reciprocal_metric
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 10, p. 61'}
---
## Statement

On $\mathbb N$, the formula
$$\delta(n,m)=\left|\frac1{n+1}-\frac1{m+1}\right|
=\frac{|n-m|}{(n+1)(m+1)}$$
defines an incomplete metric inducing the discrete topology. The sequence
$n\mapsto n$ is Cauchy for $\delta$. The ordinary metric $d(n,m)=|n-m|$
on the same set is complete.

## Proof

The map $n\mapsto1/(n+1)$ identifies this metric with the inherited metric
on the [positive reciprocal subspace](../../../theorems/reciprocal-sequence-discrete.md), which is discrete.
Its enumeration is [Cauchy without a limit in that subspace](reciprocal-cauchy-sequence.md),
so $\delta$ is incomplete. For the ordinary metric, distinct integers are
at distance at least one. The Cauchy condition with $\varepsilon=1$ therefore
makes every Cauchy sequence eventually constant, and hence convergent.
$\blacksquare$
