---
name: 'The second $\alpha$-gap in a hereditarily realcompact Hausdorff compactum'
kind: general
concerns:
  properties: [alpha-1-5, alpha-2, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank, strictly-frechet-urysohn]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.PrefixIntervals.exists_compact_hereditary_two_not_half
---
## Statement

Suppose $\mathfrak t=\mathfrak b$ or $\mathfrak b<\mathfrak d$,
where $\mathfrak t$ is the [tower number](../axioms/tower-number-aleph-one.md),
$\mathfrak b$ the [bounding number](../axioms/bounding-number-aleph-one.md)
and $\mathfrak d$ the [dominating number](../axioms/dominating-number-aleph-one.md).
There is a separable Hausdorff compactum that is
[hereditarily realcompact](../properties/hereditarily-realcompact.md),
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md),
has [$\alpha_2$](../properties/alpha-2.md) and fails
[$\alpha_{1.5}$](../properties/alpha-1-5.md). Its third
[Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md)
is empty.

## Proof

Take [unbounded increasing enumerations with almost decreasing ranges](unbounded-almost-decreasing-enumerations.md)
$(f_i)_{i<\mathfrak b}$. Choose distinct Cantor labels $x_i$.
The traces on the countable set of pairs of a finite binary string
and an integer are
$$
A_i=\{(x_i\mathbin{\upharpoonright}n,f_i(n)):n\in\mathbb N\}.
$$
Use the one-point compactification of the Ψ-space of these traces.
This is the case $r(k)=k$ of the
[interval construction](q-set-middle-alpha-gaps.md). Its proof of
$\alpha_2$ and failure of $\alpha_{1.5}$ uses only distinctness of the
$x_i$. In particular no $Q$-set hypothesis is needed here.

Label each pair by any Cantor sequence extending its string. On
$A_i$ these labels converge to $x_i$ because the string lengths tend
to infinity. The [labelling argument](labelled-psi-compactification.md)
works with any subset of the Cantor labels, giving all the asserted
topological conclusions and strong Fréchet selection. With $\alpha_2$
this yields [strict Fréchet selection](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
$\blacksquare$
