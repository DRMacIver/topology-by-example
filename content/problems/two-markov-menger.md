---
name: How much memory does a Menger strategy need?
origin: literature
status: solved-here
settled_by: 'The square of the fortissimo space of cardinality $\aleph_1$ is strategically Menger and fails to be 2-Markov Menger.'
lean:
  - declaration: TopologyByExample.FortissimoSquare.separation
    statement: 'On the fortissimo square the second player wins the Rothberger, Menger, $k$-Rothberger and $k$-Menger games, but has no winning 2-Markov Menger strategy.'
properties: [strategically-menger, 2-markov-menger]
combinations: [[strategically-menger, ~2-markov-menger]]
references:
  - {source: clontz-dow-2018-almost-compatible, locator: "Question 6 in the authors’ manuscript"}
---
## Statement

Is there a [strategically Menger](../properties/strategically-menger.md)
space that is not [2-Markov Menger](../properties/2-markov-menger.md)?

## Solution

Yes. On the [square of the fortissimo space](../spaces/fortissimo-square/index.md)
the second player can [win with single choices](../spaces/fortissimo-square/strategically-rothberger.md)
by keeping track of the countably many rows and columns left to cover
after the first inning. This also wins the Menger game.

At inning $n$ a 2-Markov strategy may use $n$, the current cover and,
when $n>0$, the preceding cover. Against any such rule,
[alternating two kinds of partitions](../spaces/fortissimo-square/2-markov-menger.md)
leaves a point uncovered. On the other hand,
[each factor is 2-Markov Menger](../spaces/fortissimo-aleph-one/2-markov-menger.md).

## Discussion

A counterexample cannot be both regular and a $G_\delta$-space.
Under those two assumptions a winning strategy gives
[$\sigma$-compactness](../theorems/regular-gdelta-space-strategically-menger-implies-sigma-compact.md).
Given a countable compact cover, at inning $n$ one can cover the
$n$th compact set by finitely many members of the current cover.
This strategy uses no preceding cover.
