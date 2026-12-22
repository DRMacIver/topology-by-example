---
name: A strong Choquet strategy from a scattered Kolmogorov quotient
kind: general
concerns:
  properties: [scattered, strongly-choquet]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.of_scattered_quotient
---
## Statement

If the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
of $X$ is [scattered](../properties/scattered.md), then $X$ is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Use the neighbourhood formulation of the strong Choquet game.

Take all subsets whose points have the same open neighbourhoods.
By the [quotient criterion](scattered-kolmogorov-quotient.md) this
family supplies a [rank](relative-piece-rank.md) $r$, with
neighbourhoods $W_x$ and sets $K_x$. Reply to a move $x_n,U_n$
with $U_n\cap W_{x_n}$.

Choose an inning $m$ minimising $r(x_m)$. All marks from that inning
onwards lie in $W_{x_m}$ and therefore in $K_{x_m}$. Each of their
neighbourhoods contains $x_m$. Thus $x_m$ belongs to every later
move and, by nesting, also to each earlier move. $\blacksquare$
