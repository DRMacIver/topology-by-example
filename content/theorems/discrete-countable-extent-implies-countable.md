---
name: Discrete spaces with countable extent are countable
kind: implication
hypotheses: [discrete, countable-extent]
conclusion: countable
axioms: []
status: lean
lean: TopologyByExample.countable_of_countableExtent
---
## Statement

A discrete space with countable extent is countable.

## Proof

In a discrete space $X$ every subset is closed and discrete, in particular $X$
itself; so if every closed discrete subset is countable, $X$ is countable.
$\blacksquare$
