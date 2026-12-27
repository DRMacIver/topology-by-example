---
name: 'Weakly uniform bases'
order: 13
status: lean
lean: TopologyByExample.TransversalFans.Data.weak_iff
---
## Statement

The fan has a [weakly uniform basis](../../../theorems/transversal-fan-uniform.md)
if and only if some cutoff $f$ makes
$R_f(n,A)\cap R_f(m,B)$ finite for every pair of distinct
nodes $(n,A),(m,B)$.

## Proof

*Sufficiency.* Take all $U(x,k)$ with $k\ge f(x)$
and all node singletons. Two distinct tips never occur together.
A tip and a node $(n,A)$ occur together only for that tip
and cutoffs at most $n$. Two distinct nodes occur together only
for their finitely many common retained tips, again at bounded
cutoffs. Thus this basis is weakly uniform.

*Necessity.* From a weakly uniform basis choose $V_x$ with
$p_x\in V_x\subseteq U(x,0)$ and a cutoff with
$U(x,f(x))\subseteq V_x$. The $V_x$ are distinct since
each contains exactly one tip. A common retained tip of
two distinct nodes gives a $V_x$ containing both nodes.
Only finitely many do. $\blacksquare$
