---
name: 'Comparison with the Fortissimo space'
order: 11
when: [compact]
status: lean
lean: TopologyByExample.CountableDeletion.fortissimo_iff
---
## Statement

Suppose $X$ is infinite and compact. In the Menger game the second
player has a winning strategy on $X'$ if and only if the second player
has one on the Fortissimo space $F(X)$ obtained by adjoining a point
with cocountable neighbourhoods to the discrete set $X$. This holds
separately for [full history](../../../properties/strategically-menger.md),
[2-Markov](../../../properties/2-markov-menger.md) and
[Markov](../../../properties/markov-menger.md) strategies, as well as
for the [Menger selection principle](../../../properties/menger.md).

## Proof

The two spaces have the same cardinality. Countable sets are
[closed in $X'$](../values/countable-sets-closed.md) and closed in
$F(X)$. Every open cover of $X'$ admits a
[finite selection with countable remainder](finite-remainder.md).
In $F(X)$ a single member containing the extra point suffices.

*Transfer in either direction.* Let $S$ be the space with a strategy,
$T$ the other space and $e:T\to S$ a bijection. Given a cover
$\mathcal U$ of $T$, choose a finite part leaving only a countable set
$C$ uncovered. Present to the strategy the cover of $S$ consisting of
all open $W$ with $C\cap e^{-1}(W)$ finite. It covers $S$ since each
point $s$ lies in the complement of the countable set $e(C)\setminus\{s\}$.

Play the chosen finite part of $\mathcal U$ together with one member
through each point of $C$ whose image is in a selected $W$. This adds
only finitely many members. A point missed throughout would have its
image missed throughout, a contradiction. Fixing all auxiliary choices
in advance preserves the memory restriction. $\blacksquare$
