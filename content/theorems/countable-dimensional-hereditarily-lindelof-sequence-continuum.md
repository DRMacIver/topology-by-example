---
name: Continuum bound for countable-dimensional hereditarily Lindelöf spaces with no injective convergent sequence
kind: implication
hypotheses: [countable-dimensional, hereditarily-lindelof, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.SpreadDimension.lindelof_sequence
lean_proof: "@TopologyByExample.SpreadDimension.lindelof_sequence X t h1 h2 h3"
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md) space with
[no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
has [cardinality at most the continuum](../properties/cardinality-at-most-c.md).

## Proof

An injective sequence in an infinite class of indistinguishable points
would converge to every point of that class. Hence each class is finite.
Apply the [bound for countable classes](countable-dimensional-hereditarily-lindelof-small-classes.md).
$\blacksquare$
