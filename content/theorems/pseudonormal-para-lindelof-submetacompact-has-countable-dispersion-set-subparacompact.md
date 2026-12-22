---
name: Subparacompactness for pseudonormal submetacompact para-Lindelöf spaces with a countable dispersion set
kind: implication
hypotheses: [pseudonormal, has-countable-dispersion-set, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_dispersion
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
with [a countable dispersion set](../properties/has-countable-dispersion-set.md)
is
[subparacompact](../properties/subparacompact.md).

## Proof

Two indistinguishable points form a connected subspace. Thus each
indistinguishability class has at most one point outside the countable
dispersion set.

Hence the
[countable class criterion](para-lindelof-pseudonormal-countable-classes.md)
applies. $\blacksquare$
