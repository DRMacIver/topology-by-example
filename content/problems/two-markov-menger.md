---
name: How much memory does a Menger strategy need?
origin: literature
status: open
properties: [strategically-menger, 2-markov-menger]
combinations: [[strategically-menger, ~2-markov-menger]]
references:
  - {source: clontz-dow-2018-almost-compatible, locator: "Question 6 in the authors’ manuscript"}
---
## Statement

Is there a [strategically Menger](../properties/strategically-menger.md)
space that is not [2-Markov Menger](../properties/2-markov-menger.md)?

## Discussion

At inning $n$ a 2-Markov strategy may use $n$, the current cover and,
when $n>0$, the preceding cover. The question is whether a winning
strategy can ever need more information.

A counterexample cannot be both regular and a $G_\delta$-space.
Under those two assumptions a winning strategy gives
[$\sigma$-compactness](../theorems/regular-gdelta-space-strategically-menger-implies-sigma-compact.md).
Given a countable compact cover, at inning $n$ one can cover the
$n$th compact set by finitely many members of the current cover.
This strategy uses no preceding cover.
