---
name: Ultrafilter limits in a support
status: lean
lean: TopologyByExample.SupportScott.tight
order: 2
---
## Statement

Let $x$ be an admissible tree and $\mathcal F$ an
[ultrafilter](../../../glossary/filter-and-ultrafilter.md) on all trees.
Suppose that for each $m$ the set of $t$ with $c_m(t)\in A_m(x)$
belongs to $\mathcal F$. Then some $r\in S(x)$ satisfies
$\{t:c_m(t)=c_m(r)\}\in\mathcal F$ for every $m$.

## Proof

Say that $\mathcal F$ is *near* $E$ if
$\{t:c_m(t)\in c_m[E]\}\in\mathcal F$ for every $m$. If it is near
a finite union it is near one of the sets. Otherwise take the largest
of the finitely many depths witnessing failure. At this depth none of
the corresponding sets belongs to the ultrafilter, so neither does
their union.

Proceed by induction on the tree. The assertion for atoms follows by
splitting the support into singletons. For $x=g_n(p,z)$, if $\mathcal F$
is near $S(p)$, apply the induction hypothesis to $p$. Otherwise
choose a depth $m$ witnessing failure. By the
[chain limit](chain-limit.md) at depth $m+1$, there is $N\ge n$ with
$A_m(g_N(p,z))=A_m(p)$. Thus $\mathcal F$ is not near $S(g_N(p,z))$.
The rest of $S(x)$ is covered by the finitely many supports $S(z_j)$
and singletons $\{g_j(p,z)\}$ for $n\le j<N$. Apply the induction
hypothesis to the selected child or take the selected singleton.
$\blacksquare$
