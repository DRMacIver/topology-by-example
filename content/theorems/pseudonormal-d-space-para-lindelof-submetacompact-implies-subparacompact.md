---
name: Subparacompactness for pseudonormal submetacompact para-Lindelöf D-spaces
kind: implication
hypotheses: [pseudonormal, van-douwen-d-space, para-lindelof, submetacompact]
conclusion: subparacompact
status: lean
lean: TopologyByExample.Burke.of_dSpace
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md)
[para-Lindelöf](../properties/para-lindelof.md)
[submetacompact](../properties/submetacompact.md) space
that is a [D-space](../properties/van-douwen-d-space.md) is
[subparacompact](../properties/subparacompact.md).

## Proof

Each $x$ specialises to a closed point. Put $K=\overline{\{x\}}$.
Assign $X\setminus K$ to every point outside $K$, and $X$ to every
point of $K$. A closed discrete set witnessing the D-space
property must meet $K$, and its singletons are closed
in the space. Given a cover member containing such a closed point,
pseudonormality separates the singleton from the complement of the
member. We obtain an open neighbourhood of $x$ with closure in that
member. This gives a
[closed refinement](para-lindelof-submetacompact-closed-refinement.md)
by countably many locally finite families, and these give
[subparacompactness](locally-finite-closed-layers-imply-subparacompact.md). $\blacksquare$
