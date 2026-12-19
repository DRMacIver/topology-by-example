---
name: A countable test for Markov single choices from labelled covers
kind: general
concerns:
  properties: [markov-rothberger, markov-k-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Selection.markov_single_iff
---
## Statement

Assign a subset $B_a$ of $Y$ to each $a\in D$. In the
[labelled cover game](labelled-markov-regions.md) with one choice
per turn the second player has a winning strategy depending only
on the inning number and current offer exactly when there is a
countable $S\subseteq Y$ such that for every $y\in Y$ there is
a $z\in S$ with
$$
\forall a\in D\qquad z\in B_a\ \Longrightarrow\ y\in B_a.
$$

## Proof

If $Y$ is empty, take $S=\emptyset$ and choose an arbitrary label
from each offer by a fixed rule. Suppose $Y$ is nonempty.

*From the countable set to a strategy.* Enumerate the nonempty set
$S$ as $(z_n)_{n\in\mathbb N}$, repeating terms as necessary. In
inning $n$ choose a label covering $z_n$. For each $y$ some $z_n$
has the stated property, so the choice at that turn covers $y$.

*From a strategy to the countable set.* Take
[regions $E_n$ coverable in one turn](labelled-markov-regions.md)
with union $Y$. For each $n$ there is a $z_n$ such that every
labelled set containing $z_n$ contains $E_n$. Otherwise the labels
whose sets fail to contain $E_n$ form a cover of the nonempty set $Y$,
contradicting the defining property of $E_n$. The range of $(z_n)$
is the required countable set. $\blacksquare$
