---
name: The Ramsey property for iterated limits
status: lean
lean: TopologyByExample.Alpha.RamseyGroup.ramsey
order: 5
---
## Statement

If $s_{i,j}\to y_i$ as $j\to\infty$ for each $i$ and $y_i\to z$,
there is an infinite $M\subseteq\mathbb N$ such that for every
neighbourhood $U$ of $z$ there is a $k$ with
$$
s_{i,j}\in U\qquad(i,j\in M,\ k<i<j).
$$

## Proof

Take $M$ from [agreement with the row limits](selection.md). Choose
a finite set of characters on which agreement with $z$ suffices for
membership in $U$. For all sufficiently late $i$, $y_i$ agrees with
$z$ on these characters. For all sufficiently late $j\in M$,
$s_{i,j}$ agrees with $y_i$ on them for every earlier $i\in M$.
Take $k$ beyond both thresholds. $\blacksquare$
