---
name: Countable spaces are Markov Rothberger
kind: implication
hypotheses: [countable]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.CoverGames.markov_of_countable
---
## Statement

Countable spaces are Markov Rothberger.

## Proof

For a nonempty space, list the points as $x_0,x_1,\ldots$, allowing repetitions.
At turn $n$ choose a cover member containing $x_n$. In the empty space take
the empty set, the only possible member of a nonempty cover. $\blacksquare$
