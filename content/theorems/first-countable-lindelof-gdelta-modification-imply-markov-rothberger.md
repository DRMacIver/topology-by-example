---
name: 'A Markov strategy from countable local bases'
kind: implication
hypotheses: [first-countable, lindelof-gdelta-modification]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.LindelofGDeltaModification.markov
---
## Statement

A [first countable space](../properties/first-countable.md) with a
[Lindelöf $G_\delta$ modification](../properties/lindelof-gdelta-modification.md)
is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

For each $x$ the intersection of all its neighbourhoods equals the
intersection of a countable open neighbourhood base at $x$. These
$G_\delta$ sets [have a countable subcover](lindelof-gdelta-modification-covers.md).
Assign a separate turn to each corresponding point. On that turn
choose a member of the current cover containing the point, hence
containing the entire intersection. Fix the choices in advance for
each turn and cover, choosing arbitrarily on any unused turns.
$\blacksquare$
