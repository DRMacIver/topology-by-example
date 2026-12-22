---
name: Two-cover memory under stronger game hypotheses
origin: here
status: solved-here
settled_by: 'The square of the fortissimo space of cardinality $\aleph_1$ witnesses all three combinations.'
lean:
  - declaration: TopologyByExample.FortissimoSquare.separation
    statement: 'On the fortissimo square the second player wins the Rothberger, Menger, $k$-Rothberger and $k$-Menger games, but has no winning 2-Markov Menger strategy.'
literature_search: 'The paper of Clontz and Dow asks the unrestricted question. A search for 2-Markov Menger strategies and the one-point Lindelöfification did not yield a resolution of these variants.'
properties: [strategically-rothberger, strategically-k-menger, strategically-k-rothberger, 2-markov-menger]
combinations:
  - [strategically-rothberger, ~2-markov-menger]
  - [strategically-k-menger, ~2-markov-menger]
  - [strategically-k-rothberger, ~2-markov-menger]
references:
  - {source: clontz-dow-2018-almost-compatible, locator: "Question 6 in the authors’ manuscript"}
---
## Statement

Can a space fail to be [2-Markov Menger](../properties/2-markov-menger.md)
if the second player has a winning strategy in the Rothberger game?
What if the hypothesis is instead a winning strategy in the $k$-Menger
game, or in the $k$-Rothberger game?

## Solution

Yes in all three cases. The [fortissimo square](../spaces/fortissimo-square/results/separation.md)
that answers the [ordinary Menger question](two-markov-menger.md)
already admits a [winning Rothberger strategy](../spaces/fortissimo-square/strategically-rothberger.md).
Its compact sets are finite, so the second player also
[wins the $k$-Rothberger game](../spaces/fortissimo-square/strategically-k-rothberger.md)
and hence [the $k$-Menger game](../theorems/strategically-k-rothberger-implies-strategically-k-menger.md).
