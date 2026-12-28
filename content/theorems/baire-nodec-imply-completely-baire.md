---
name: Baire nodec spaces are completely Baire
kind: implication
hypotheses: [baire, nodec]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_nodec
---
## Statement

Every [Baire](../properties/baire.md) [nodec](../properties/nodec.md)
space is [completely Baire](../properties/completely-baire.md).

## Proof

Let $F$ be closed in $X$. Suppose a nonempty relatively open subset $U$
of $F$ is meagre in itself. A nowhere dense subset of $U$ is nowhere
dense in $X$, since any nonempty open set in its closure would meet $U$
in a nonempty relatively open set. Thus $U$ is meagre in $X$ and
contains no nonempty open subset of $X$.

Writing $U=F\cap V$ with $V$ open in $X$ gives
$V\cap\operatorname{int} F=\emptyset$. Hence $U$ lies in the nowhere
dense boundary of $F$ and is [discrete](nodec-iff-nowhere-dense-discrete.md).
This contradicts meagreness in itself. The
[local Baire criterion](baire-of-open-second-category.md) now gives
the Baire property for $F$. $\blacksquare$
