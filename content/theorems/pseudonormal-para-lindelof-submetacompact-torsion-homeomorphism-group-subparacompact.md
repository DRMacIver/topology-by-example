---
name: Subparacompactness for pseudonormal submetacompact para-Lindelöf spaces with torsion homeomorphism group
kind: implication
hypotheses: [pseudonormal, torsion-homeomorphism-group, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_torsion
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
with [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is
[subparacompact](../properties/subparacompact.md).

## Proof

An infinite class of indistinguishable points contains distinct points
$x_n$ indexed by $n\in\mathbb Z$. Sending $x_n$ to $x_{n+1}$ and fixing
every other point would preserve all open sets, giving a homeomorphism
of infinite order.

Hence the
[countable class criterion](para-lindelof-pseudonormal-countable-classes.md)
applies. $\blacksquare$
