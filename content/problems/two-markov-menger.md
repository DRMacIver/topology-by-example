---
name: How much memory does a Menger strategy need?
origin: literature
status: solved-here
settled_by: The product of the fortissimo spaces of cardinalities $\aleph_1$ and $\aleph_2$ is strategically Rothberger and fails the 2-Markov Menger property.
lean:
  - declaration: TopologyByExample.FortissimoProduct.strategic
    statement: The second player has a winning Rothberger strategy on the product.
  - declaration: TopologyByExample.FortissimoProduct.not_twoMarkov
    statement: The second player has no winning 2-Markov Menger strategy on the product.
properties: [strategically-menger, 2-markov-menger]
combinations: [[strategically-menger, ~2-markov-menger]]
references:
  - {source: clontz-dow-2018-almost-compatible, locator: "Question 6 in the authors’ manuscript"}
---
## Statement

Is there a [strategically Menger](../properties/strategically-menger.md)
space that is not [2-Markov Menger](../properties/2-markov-menger.md)?

## Solution

Yes. On the [product of two fortissimo spaces](../spaces/fortissimo-product/index.md)
the second player can [win the Rothberger game](../spaces/fortissimo-product/strategically-rothberger.md),
which [suffices to win the Menger game](../theorems/strategically-rothberger-implies-strategically-menger.md).
Alternating covers by rows and by columns
[defeats every 2-Markov Menger strategy](../spaces/fortissimo-product/2-markov-menger.md).

At inning $n$ a 2-Markov strategy may use $n$, the current cover and,
when $n>0$, the preceding cover.

A counterexample cannot be both regular and a $G_\delta$-space.
Under those two assumptions a winning strategy gives
[$\sigma$-compactness](../theorems/regular-gdelta-space-strategically-menger-implies-sigma-compact.md).
Given a countable compact cover, at inning $n$ one can cover the
$n$th compact set by finitely many members of the current cover.
This strategy uses no preceding cover.
