---
name: Subparacompact C-spaces are ultraparacompact
kind: implication
hypotheses: [c-space, subparacompact]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.CSpace.ultra_of_subpara
---
## Statement

Every [subparacompact](../properties/subparacompact.md)
[$C$-space](../properties/c-space.md) is
[ultraparacompact](../properties/ultraparacompact.md).

## Proof

The [least point argument](scott-subparacompact-implies-ultraparacompact.md)
uses only subparacompactness to obtain a partition by principal upper
sets that refines every open cover. Comparable points belong to the
same part.

In a $C$-space every $x$ belongs to the interior of some principal
upper set $\uparrow y$. All points of this set are comparable to
$y$, so the whole set belongs to the part containing $x$. Hence all
parts are open. $\blacksquare$
