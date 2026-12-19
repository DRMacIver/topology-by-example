---
name: Normal submetacompact para-Lindelöf spaces are subparacompact
kind: implication
hypotheses: [normal, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_normal
---
## Statement

Every [normal](../properties/normal.md) [para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
is
[subparacompact](../properties/subparacompact.md).

## Proof

For each $x$, its closure is compact by submetacompactness and contains
a minimal nonempty closed set $F$, as in the
[point closure argument](para-lindelof-pseudonormal-countable-classes.md).
Every open cover has a member $U$ containing $F$, since the points of
$F$ are indistinguishable. Normality separates $F$ and $X\setminus U$
by disjoint open sets. The open set about $F$ contains $x$ and its
closure lies in $U$. This gives a
[closed refinement](para-lindelof-submetacompact-closed-refinement.md)
by countably many locally finite families, and these give
[subparacompactness](locally-finite-closed-layers-imply-subparacompact.md). $\blacksquare$
