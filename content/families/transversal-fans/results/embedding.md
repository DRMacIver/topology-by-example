---
name: 'Compact tests by single nodes'
order: 21
when: [includes-countable, continuum-alphabet]
status: lean
lean: TopologyByExample.TransversalFans.Data.IncludesCountable.tests
---
## Statement

Suppose $|K|=\mathfrak c$ and every countable partial
transversal is present at its level. Then the fan satisfies
the [compact test condition](../../../theorems/transversal-fan-obstruction.md).

## Proof

Use all tips as the designated points and $U(x,0)$
as their prescribed neighbourhoods. Given open neighbourhoods
$V_x$ of the tips, take a cutoff $f$ with
$U(x,f(x))\subseteq V_x$. By the
[diagonal argument](../../../theorems/transversal-fan-diagonal.md)
there is a partial transversal $B$ of size $\mathfrak c$ at
level $n$ with $f\le n$ on $B$. Index $B$ by the reals.

For each countable $T\subseteq B$ use the singleton consisting
of the node $(n,T)$ as the compact test. It meets $V_x$
for $x\in T$ and misses $U(x,0)$ for $x\in B\setminus T$. $\blacksquare$
