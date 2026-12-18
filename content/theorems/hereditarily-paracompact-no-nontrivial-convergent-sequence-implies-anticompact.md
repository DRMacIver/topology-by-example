---
name: Hereditarily paracompact spaces without nontrivial convergent sequences are anticompact
kind: implication
hypotheses: [hereditarily-paracompact, ~has-nontrivial-convergent-sequence]
conclusion: anticompact
status: lean
lean: TopologyByExample.CompactSequenceTests.anticompact_hp
---
## Statement

A [hereditarily paracompact](../properties/hereditarily-paracompact.md)
space with [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [anticompact](../properties/anticompact.md).

## Proof

An infinite compact subspace would contain an injective sequence.
The subspace inherits hereditary paracompactness, so it is
[sequentially compact](countably-compact-hereditarily-paracompact-implies-sequentially-compact.md).
A convergent subsequence would then give an injective convergent sequence
in the ambient space, a contradiction. $\blacksquare$
