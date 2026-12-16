---
name: Regular Markov $k$-Menger spaces are hemicompact
kind: implication
hypotheses: [regular, markov-k-menger]
conclusion: hemicompact
status: lean
lean: TopologyByExample.CoverGames.hemi_of_regular_markovK
cross_ids:
  pi-base: [T000392]
---
## Statement

Every [regular](../properties/regular.md)
[Markov $k$-Menger](../properties/markov-k-menger.md) space is
[hemicompact](../properties/hemicompact.md).

## Proof

Fix a winning Markov strategy. Let $R_n$ consist of the points covered
by its response at inning $n$ to every open $k$-cover. Every compact set
lies in some $R_n$. Otherwise we could play at each inning a cover whose
response misses a point of that compact set.

Every open cover has a finite subfamily covering $R_n$. Indeed, if no
finite subfamily covers the whole space, its finite unions form a
$k$-cover, so use the finitely many unions selected at inning $n$.
By regularity $\overline{R_n}$ is compact. Extend an open cover of the
closure to the whole space by adding the complement of the closure.
Refine by open sets whose closures lie in members of this extended cover.
Finitely many refined sets cover $R_n$, so their closures cover
$\overline{R_n}$. The corresponding original members suffice. $\blacksquare$
