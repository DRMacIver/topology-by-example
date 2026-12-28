---
name: 'Čech completeness from pseudocompactness and a $G_\delta$ diagonal'
kind: implication
hypotheses: [completely-regular, pseudocompact, t1, gdelta-diagonal]
conclusion: cech-complete
status: lean
lean: TopologyByExample.OpenClusters.cech_complete
---
## Statement

A completely regular pseudocompact $T_1$ space $X$ with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) is Čech complete.

## Proof

Write the diagonal as $\bigcap_n W_n$ with $W_n$ open in $X^2$.
For each $x$ choose an open neighbourhood $U_n(x)$ with
$$
 \overline{U_n(x)}\times\overline{U_n(x)}\subseteq W_n.
$$
Indeed, take an open rectangle about $(x,x)$ in $W_n$ and shrink
the intersection of its sides using regularity.

If an ultrafilter contains some $U_n(x_n)$ at every stage, their
closures have at most one common point. Any two such points give
a pair in every $W_n$. The [ultrafilter test](pseudocompact-ultrafilter-test.md)
gives convergence, proving the [cover criterion](cech-complete-cover-criterion.md). $\blacksquare$
