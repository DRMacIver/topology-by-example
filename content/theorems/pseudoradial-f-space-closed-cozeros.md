---
name: Closed cozero sets in pseudoradial F-spaces
kind: general
concerns:
  properties: [pseudoradial, f-space]
status: lean
lean: TopologyByExample.FSpace.closed_of_pseudoradial
---
## Statement

Every cozero set of a [pseudoradial](../properties/pseudoradial.md)
[F-space](../properties/f-space.md) is closed.

## Proof

Write the cozero set as $\{f>0\}$ for a continuous nonnegative
real-valued function $f$. If it is not closed, a transfinite sequence
in it converges to a point $x$ where $f(x)=0$. For each $n$ choose
a threshold beyond which $f<1/(n+1)$. These thresholds tend to the
end of the index order, since the positive value at any fixed index
forces all sufficiently late thresholds to exceed that index.

The corresponding terms form an ordinary sequence converging to $x$.
Pass to a subsequence whose values $r_n$ under $f$ decrease strictly
to zero. The open sets
$$A=\bigcup_n(r_{4n+2},r_{4n}),\qquad
B=\bigcup_n(r_{4n+4},r_{4n+2})$$
are disjoint and contain respectively $r_{4n+1}$ and $r_{4n+3}$
for every $n$. Their inverse images are cozero sets since open sets
in the real line are cozero sets. Both closures contain $x$,
contradicting the F-space property. $\blacksquare$
