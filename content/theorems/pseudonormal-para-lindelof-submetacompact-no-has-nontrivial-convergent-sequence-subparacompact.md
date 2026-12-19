---
name: Subparacompactness for pseudonormal submetacompact para-Lindelöf spaces without injective convergent sequences
kind: implication
hypotheses: [pseudonormal, ~has-nontrivial-convergent-sequence, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_sequence
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
with [no injective convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is
[subparacompact](../properties/subparacompact.md).

## Proof

If an indistinguishability class were infinite, an injective sequence
in it would converge to each of its points.

Hence the
[countable class criterion](para-lindelof-pseudonormal-countable-classes.md)
applies. $\blacksquare$
