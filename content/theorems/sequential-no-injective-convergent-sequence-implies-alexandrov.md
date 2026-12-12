---
name: Sequential spaces without nontrivial convergent sequences are Alexandrov
kind: implication
hypotheses: [sequential, ~has-nontrivial-convergent-sequence]
conclusion: alexandrov
status: lean
lean: TopologyByExample.alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
---
## Statement

Every [sequential](../properties/sequential.md) space without an [injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [Alexandrov](../properties/alexandrov.md).

## Proof

Let a sequence converge to a point in an intersection of open sets. Its range is finite, since otherwise it would have an injective subsequence. The open sets have only finitely many distinct traces on this range. Choosing one set for each trace shows that the sequence eventually belongs to their intersection. Thus the intersection is sequentially open and hence open. $\blacksquare$
