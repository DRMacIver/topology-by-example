---
name: 'First and weak first countability from $\alpha_4$ and countable $cs^*$-character without separation axioms'
kind: general
concerns:
  properties: [alpha-4, alpha-1, sequential, weakly-first-countable, frechet-urysohn, first-countable]
status: lean
lean: TopologyByExample.Alpha.CountableCsStar.unrestricted
---
## Statement

Suppose $X$ has [$\alpha_4$](../properties/alpha-4.md). At each $x$
suppose there is a countable family $\mathcal L_x$ such that, given
an open neighbourhood $U$ of $x$ and an infinite set $S$ converging
to $x$, some member of $\mathcal L_x$ lies in $U$ and meets $S$
infinitely often. Convergence of a set means that each neighbourhood
of the limit misses only finitely many points of the set.

Then $X$ has [$\alpha_1$](../properties/alpha-1.md).
If $X$ is [sequential](../properties/sequential.md), then it is
[weakly first countable](../properties/weakly-first-countable.md).
If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md), then
it is [first countable](../properties/first-countable.md).

## Proof

The [finite union argument](alpha-4-countable-cs-star.md) gives
$\alpha_1$ and decreasing sets $B_n(x)$ absorbing all converging
sets at $x$ and refining all open neighbourhoods of $x$. Adjoin
to each $B_n(x)$ the intersection of all neighbourhoods of $x$.
The enlarged sets still refine all open neighbourhoods.

Every sequence converging to $x$ meets each enlarged set.
Otherwise its range is finite by absorption. The union of the
singleton closures of the terms is then closed and contains $x$,
so some term lies in every neighbourhood of $x$, a contradiction.

In a sequential space, if each $x\in U$ has some enlarged set inside
$U$, the complement of $U$ is sequentially closed and therefore closed.
This gives a weak base. In a Fréchet–Urysohn space each enlarged set is
a neighbourhood, as otherwise a sequence from its complement would
converge to $x$. $\blacksquare$
