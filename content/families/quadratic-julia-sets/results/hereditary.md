---
name: 'Local connectedness of connected subsets'
status: lean
lean: TopologyByExample.hereditarilyLocallyConnected_juliaSet_iff
order: 17
---
## Statement

Every connected subset of $J_c$ is locally connected if and only if
$c\notin M$ or $J_c$ is locally connected.

## Proof

If $c\notin M$ or $J_c$ is locally connected then $J_c$ is
[finitely Suslinian](finitely-suslinian.md). It is also [compact](../values/compact.md)
and metrizable, so [every connected subset is locally connected](../../../theorems/finitely-suslinian-hereditary.md).
For the converse, when $c\in M$ the [whole Julia set](connectedness.md)
is one of the connected subsets. $\blacksquare$
