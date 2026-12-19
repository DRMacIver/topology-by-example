---
name: Subparacompactness for pseudonormal submetacompact para-Lindelöf spaces with countably many homeomorphisms
kind: implication
hypotheses: [pseudonormal, countable-homeomorphism-group, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_countable
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
with [countably many homeomorphisms](../properties/countable-homeomorphism-group.md)
is
[subparacompact](../properties/subparacompact.md).

## Proof

Fix one point of an indistinguishability class. Interchanging it with
any point of the class preserves all open sets. Distinct choices give
distinct homeomorphisms, so the class is countable.

Hence the
[countable class criterion](para-lindelof-pseudonormal-countable-classes.md)
applies. $\blacksquare$
