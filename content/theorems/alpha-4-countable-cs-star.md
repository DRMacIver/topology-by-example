---
name: 'Spaces with $\alpha_4$ and countable $cs^*$-character have $\alpha_1$'
kind: general
concerns:
  properties: [alpha-4, alpha-1, sequential, weakly-first-countable, frechet-urysohn, first-countable, t1]
status: lean
lean: TopologyByExample.Alpha.CountableCsStar.consequences
---
## Statement

Suppose $X$ has [$\alpha_4$](../properties/alpha-4.md). At each
$x\in X$ suppose there is a countable family $\mathcal L_x$ with the
following property. Given an open neighbourhood $U$ of $x$ and an infinite
set $S$ converging to $x$, some $L\in\mathcal L_x$ lies in $U$ and meets
$S$ infinitely often. Here convergence means that each neighbourhood of
$x$ misses only finitely many points of $S$. In a $T_1$ space this is
the countable $cs^*$-character condition.

Then $X$ has [$\alpha_1$](../properties/alpha-1.md).
If $X$ is [$T_1$](../properties/t1.md), two further conclusions hold.

* If $X$ is [sequential](../properties/sequential.md), it is
  [weakly first countable](../properties/weakly-first-countable.md).
* If $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
  it is [first countable](../properties/first-countable.md).

## Proof

Call a set *absorbing at $x$* if it contains all but finitely many
points of every set converging to $x$.

*Finite unions suffice.* Fix $x\in U$ with $U$ open. Add the empty set
to $\mathcal L_x$. List the members contained in $U$, with repetitions
if necessary, and let $V_n$ be the union through position $n$.
If no $V_n$ is absorbing at $x$, choose a countably infinite set
$S_n$ converging to $x$ outside $V_n$. Thin these to pairwise disjoint
infinite sets by taking one fresh point successively from each set
in an enumeration that visits each index infinitely often.

By $\alpha_4$ some set converging to $x$ meets infinitely many of the
thinned sets. Keep just one point from each set met. This still gives
an infinite set converging to $x$, but it meets each $V_n$ only finitely,
contrary to the hypothesis on $\mathcal L_x$.

*Decreasing families.* There are only countably many finite unions of
members of $\mathcal L_x$. List those absorbing at $x$, repeating
members if necessary. The list is nonempty by taking $U=X$ above.
Intersect successive initial segments and adjoin $x$ to each intersection.
The resulting sets $B_n(x)$ decrease, are absorbing, and refine every
open neighbourhood of $x$.

*Amalgamation.* Given countably infinite sets $S_n$ converging to $x$,
take $\bigcup_n(S_n\cap B_n(x))$. It contains almost all of each
$S_n$. Each neighbourhood of $x$ contains every term of this union
from some index onwards and misses only finitely many points of each
earlier term. This proves $\alpha_1$.

*Countability conclusions.* Assume $X$ is $T_1$. A sequence converging
to $x$ must meet every $B_n(x)$. Otherwise its range would be finite
by absorption and hence closed, yet would omit its limit.
Thus if $U$ contains some $B_n(x)$ at each $x\in U$, its complement
is sequentially closed. In a sequential space this proves that $U$
is open, giving a weak base. In a Fréchet–Urysohn space each $B_n(x)$
is itself a neighbourhood, since otherwise a sequence in its complement
would converge to $x$. This gives first countability. $\blacksquare$
