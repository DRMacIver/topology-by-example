---
name: 'A countable projection testing compact sets'
order: 9
status: lean
lean: TopologyByExample.IdealPoint.Ranked.Tree.Panel.compact_hits
---
## Statement

Use the labels $x_{\alpha,n}$ in the construction of the
[small rows](../../ideal-point-spaces/results/rows.md). In $X_1$
let $t_{\alpha,n}$ be the characteristic function of the children
of $x_{\alpha,n}$. Fix $n$ and project $X_1$ onto the countable
family of coordinates for finite subsets of the grid $r(n,i,j)$,
choosing one label per finite subset and using $d(n,s)$ for the
subsets coding strings. Write $Y$
for the image. For any compact subset $K$ of $Y$, the set of
$\alpha$ for which $t_{\alpha,n}$ projects into $K$ is countable.

## Proof

Suppose uncountably many $\alpha$ have their projections in $K$.
By [simultaneous descents](../../ideal-point-spaces/results/descents.md)
there are distinct $\alpha_k$ and a sequence $f$ of natural numbers
such that the first $k$ terms of $f$ code a descent for $\alpha_k$.
For $k\ge i$ the coordinate $d(n,f|_i)$ of $t_{\alpha_k,n}$ is one.
A convergent subsequence of the projections in the compact metrizable
space $K$ therefore has a limit taking value one at every
$d(n,f|_i)$. No admitted support contains such a branch, by the
[calculation of the limit support](../../ideal-point-spaces/results/rows.md).
This contradicts membership in $Y$. $\blacksquare$
