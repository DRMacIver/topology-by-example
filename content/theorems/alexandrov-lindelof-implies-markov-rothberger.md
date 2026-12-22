---
name: Lindelöf Alexandrov spaces are Markov Rothberger
kind: implication
hypotheses: [alexandrov, lindelof]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.CoverGames.markov_of_alexandrov_lindelof
cross_ids:
  pi-base: [T000612]
---
## Statement

Every [Lindelöf](../properties/lindelof.md) [Alexandrov](../properties/alexandrov.md)
space is [Markov Rothberger](../properties/markov-rothberger.md).

## Proof

In a nonempty space choose a countable subcover from the cover by least
open neighbourhoods. Enumerate their centres as $x_n$, allowing repetitions.
On turn $n$ pick a member of the current cover containing $x_n$. It contains
the least open neighbourhood of $x_n$, so the choices cover the space.
In the empty space any legal choices win. $\blacksquare$
