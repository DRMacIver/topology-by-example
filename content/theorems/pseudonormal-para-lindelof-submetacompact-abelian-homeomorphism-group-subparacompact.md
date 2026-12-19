---
name: Subparacompactness for pseudonormal submetacompact para-Lindelöf spaces with commuting homeomorphisms
kind: implication
hypotheses: [pseudonormal, abelian-homeomorphism-group, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_abelian
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
with [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md)
is
[subparacompact](../properties/subparacompact.md).

## Proof

Each transposition of indistinguishable points preserves all open sets.
Three indistinguishable points would therefore give two noncommuting
homeomorphisms, by interchanging the first with each of the others.

Hence the
[countable class criterion](para-lindelof-pseudonormal-countable-classes.md)
applies. $\blacksquare$
