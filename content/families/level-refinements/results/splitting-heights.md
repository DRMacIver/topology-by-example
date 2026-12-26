---
name: Prescribing principal heights and splitting infinite closed sets
order: 1
status: lean
lean: TopologyByExample.LevelRefinement.Beta.splitting_heights
---
## Statement

Given $f:\mathbb N\to\mathbb N$, there is a height function $h_f$
with $h_f(\hat n)=f(n)$ for each $n$. For any infinite set
$S\subseteq\beta\mathbb N$ and any $m\in\mathbb N$ there is a free
ultrafilter of height $m$ in the closure of $S$ in $\beta\mathbb N$.

## Proof

Let $\kappa=2^{\mathfrak c}$ be the
[cardinality of $\beta\mathbb N$](../../../spaces/stone-cech-naturals/results/cardinality.md).
There are at most $\kappa$ pairs $(B,m)$ consisting of a countably
infinite subset $B$ of $\beta\mathbb N$ and a natural number $m$,
since $\kappa^{\aleph_0}=\kappa$.

Well-order these pairs in order type at most the initial ordinal of
$\kappa$. At $(B,m)$ choose a previously unused free point of the
ordinary closure of $B$, outside $B$ itself, and give it height $m$.
There are [$\kappa$ eligible points](../../../spaces/novak-space/results/selection.md)
and fewer than $\kappa$ previous choices. Give the principal points the
prescribed heights and assign any heights to the remaining free points.

Every infinite $S$ contains a countably infinite $B$. The choice at
$(B,m)$ belongs to the ordinary closure of $S$ and has the required
height. In particular, every infinite closed set meets every level,
so $h_f$ is splitting.
$\blacksquare$
