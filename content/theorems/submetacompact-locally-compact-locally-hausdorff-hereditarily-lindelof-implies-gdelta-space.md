---
name: 'Closed sets in locally compact locally Hausdorff hereditarily Lindelöf spaces'
kind: implication
hypotheses: [submetacompact, locally-compact, locally-hausdorff, hereditarily-lindelof]
conclusion: gdelta-space
status: lean
lean: TopologyByExample.HalfLineBridges.compact_gdelta
---
## Statement

A [submetacompact](../properties/submetacompact.md),
[locally compact](../properties/locally-compact.md),
[locally Hausdorff](../properties/locally-hausdorff.md),
[hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
space is a [$G_\delta$ space](../properties/gdelta-space.md).

## Proof

Given $x$, choose a Hausdorff neighbourhood of $x$ and then a compact
neighbourhood $K$ of $x$ inside it. Thus $K$ is compact Hausdorff, hence
[regular](t2-weakly-locally-compact-implies-regular.md).
The conclusion follows from the
[criterion using regular neighbourhoods](submetacompact-regular-neighbourhoods-gdelta.md).
$\blacksquare$
