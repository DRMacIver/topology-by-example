---
name: 'Integer trace extensions preserve weight'
order: 6
status: lean
lean: TopologyByExample.MooreTraces.Data.weight
---
## Statement

With weight taken to be at least $\aleph_0$, the spaces $X$ and
$Y$ have the same weight.

## Proof

Let $\kappa=w(X)$. Choose from $\mathcal B$ a subfamily
of size at most $\kappa$ still forming a base by the
[small subfamily lemma](../../../theorems/moore-trace-smaller-base.md).
Its [lifts and the integer singletons](smaller-base.md)
number at most $\kappa\cdot\aleph_0+\aleph_0=\kappa$.
Conversely, any base of $Y$ restricts to a base on the
[copy of $X$](embedding.md). $\blacksquare$
