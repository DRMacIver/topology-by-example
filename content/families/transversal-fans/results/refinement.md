---
name: 'A cutoff from a refinement'
order: 8
status: lean
lean: TopologyByExample.TransversalFans.Data.refinement_cut
---
## Statement

Let $\mathcal V$ be an open cover refining the cover
formed by the $U(x,0)$ and node singletons. There are
a cutoff $f$ and distinct sets $V_x$, one per branch, such that
$V_x\in\mathcal V$ and $(n,A)\in V_x$ whenever $x\in R_f(n,A)$.

## Proof

For each tip $p_x$ choose $V_x\in\mathcal V$ containing
it. The only member of the original cover containing $p_x$
is $U(x,0)$. Therefore $V_x\subseteq U(x,0)$ and $V_x$
contains no other tip. Choose $f(x)$ with
$U(x,f(x))\subseteq V_x$. $\blacksquare$
