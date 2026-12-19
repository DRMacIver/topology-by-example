---
name: First countable spaces without nontrivial convergent sequences are locally finite
kind: implication
hypotheses: [first-countable, ~has-nontrivial-convergent-sequence]
conclusion: locally-finite
status: lean
lean: TopologyByExample.NetworkSequences.locallyFinite
---
## Statement

Every [first countable](../properties/first-countable.md) space without a
[nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [locally finite](../properties/locally-finite.md).

## Proof

Every point has a countable neighbourhood base. If any point lacked
a finite neighbourhood, an [injective sequence would converge to it](countable-character-infinite-neighbourhoods-convergent-sequence.md).
$\blacksquare$
