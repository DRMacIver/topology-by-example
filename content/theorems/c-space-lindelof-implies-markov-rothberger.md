---
name: Lindelöf C-spaces are Markov Rothberger
kind: implication
hypotheses: [c-space, lindelof]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.CoverGames.markov_of_cSpace_lindelof
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [$C$-space](../properties/c-space.md)
is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

The interiors of the principal upper sets $\uparrow y$ cover the space.
Take a countable subcover. In a nonempty space list its centres as
$y_0,y_1,\ldots$, repeating centres if necessary. On turn $n$ choose a
member of the current cover containing $y_n$. It contains the whole of
$\uparrow y_n$, so the responses cover the space. On the empty space any
legal choices win. $\blacksquare$
