---
name: Coherence of the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.t2, result.coherent]
status: lean
lean: TopologyByExample.FiniteUpper.coherent
lean_proof: 'fun h ↦ @TopologyByExample.FiniteUpper.coherent X _ h'
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) of a Hausdorff
space is coherent.

## Proof

Let $K,L$ be compact saturated subsets of $H(X)$. An ultrafilter on
$H(X)$ containing $K\cap L$ converges to some $A\in K$ and some $B\in L$
by compactness.

For every open $U$ containing $A\cap B$, the finite sets $A\setminus U$
and $B\setminus U$ are disjoint and have disjoint open neighbourhoods
$V,W$ by Hausdorffness. The ultrafilter contains both $\Box(U\cup V)$ and
$\Box(U\cup W)$, hence also their intersection $\Box U$.

In particular $A\cap B$ cannot be empty, since then we could take
$U=\varnothing$. Thus the ultrafilter converges to $A\cap B$. Saturated
sets contain all nonempty subsets of each of their members, so this limit
belongs to $K\cap L$. This proves compactness of the intersection. $\blacksquare$
