---
name: Relative compact neighbourhoods from $\alpha_4$ and the $k$-Menger game
kind: general
concerns:
  properties: [frechet-urysohn, alpha-4, strategically-k-menger]
status: lean
lean: TopologyByExample.CoverGames.relative_at_of_frechet_alphaFour
---
## Statement

Suppose $X$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md),
has [property $\alpha_4$](../properties/alpha-4.md) and is
[strategically $k$-Menger](../properties/strategically-k-menger.md).
Every $p\in X$ has a neighbourhood $V$ such that each open cover of
$X$ has a finite subfamily covering $V$.

## Proof

Call a set with this covering property relatively compact. Write
$P$ for the intersection of the neighbourhoods of $p$. It is compact,
since any open set containing $p$ contains $P$.

Two facts about $p$ suffice. First, it has countable tightness, by
the Fréchet–Urysohn property. Second, given countable sets $S_n$
disjoint from $P$ with $p\in\overline{S_n}$, some compact set meets
infinitely many $S_n$. Indeed, take a sequence from each $S_n$
converging to $p$. Each range is infinite, since any finite set
disjoint from $P$ misses some neighbourhood of $p$. Apply $\alpha_4$
to the ranges and adjoin $p$ to the resulting convergent set.

Fix a winning strategy for the second player. For each finite play
$h$ following it, let $A_h$ consist of the points covered by the
reply to *every* possible next move. This set is relatively compact.
For an open cover with no finite subcover, the finite unions of
members form a $k$-cover. The reply covers $A_h$ using only finitely
many original members. For $y\notin A_h$, choose an extension
$T(h,y)$ by one round whose reply misses $y$.

Suppose $p$ has no relatively compact neighbourhood. For each finite
family $F$ of histories, $P\cup\bigcup_{h\in F}A_h$ is relatively
compact. By countable tightness choose a countable set $S(F)$ in
its complement with $p$ in its closure. Starting with the empty
history, build a countable family $D$ of histories closed under
adjoining $T(h,y)$ for finite $F\subseteq D$, $h\in F$ and
$y\in S(F)$. Countably many iterations suffice, since each $F$
already appears at a finite stage.

Exhaust $D$ by increasing finite families $F_n$. Take a compact $K$
meeting infinitely many $S(F_n)$. At any history $h\in D$, choose
$n$ with $h\in F_n$ and $y\in K\cap S(F_n)$. Continue to $T(h,y)$.
This produces a play in which every reply misses a point of $K$,
contradicting the winning strategy. $\blacksquare$
