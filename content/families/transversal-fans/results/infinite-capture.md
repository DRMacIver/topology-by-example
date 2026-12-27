---
name: 'Infinite capture prevents finite cutoffs'
order: 14
when: [captures-infinite]
status: lean
lean: TopologyByExample.TransversalFans.Data.CapturesInfinite.no_cuts
---
## Statement

If $K$ is infinite and every infinite partial transversal
is captured in an infinite set, no cutoff leaves all the
retained sets finite.

## Proof

Given $f$, the [diagonal argument](../../../theorems/transversal-fan-diagonal.md)
gives a level $n$ and an infinite partial transversal $B$
at that level with $f(x)\le n$ for every $x\in B$. Choose
$A\in\mathcal A_n$ with $A\cap B$ infinite. Then
$A\cap B\subseteq R_f(n,A)$. $\blacksquare$
