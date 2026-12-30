---
name: 'The Markov Rothberger property for separable R₁ nodec spaces of countable extent'
kind: implication
hypotheses: [separable, r1, nodec, countable-extent]
conclusion: markov-rothberger
axioms: [~bounding-number-aleph-one]
status: lean
lean: TopologyByExample.NodecDensity.markov
---
## Statement

Assume $\mathfrak b>\aleph_1$. Every separable $R_1$ nodec space
of countable extent is
[Markov Rothberger](../properties/markov-rothberger.md).

## Proof

Use the [selection theorem](large-bounding-separable-nodec-selection.md)
in the $R_1$ case, covering one indistinguishability class per inning. $\blacksquare$
