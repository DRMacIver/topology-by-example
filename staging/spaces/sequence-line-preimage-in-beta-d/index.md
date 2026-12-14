---
name: "Preimage of the diagonal sequence line in $\\beta D$"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SequenceLinePreimageInBetaD
  module: TopologyByExample.Wip.SatSJE
forms:
  subject: 'the preimage of the diagonal sequence line in $\\beta D$'
---
## Definition

Let $X$ be the [diagonal sequence line](../diagonal-sequence-line/index.md), let $D$ be the set $X$ with the discrete topology, and let $\\alpha X$ be the one-point compactification of $X$, which is compact Hausdorff because $X$ is locally compact Hausdorff. The identity map $D \\to X \\subseteq \\alpha X$ has a unique continuous extension $\\varphi \\colon \\beta D \\to \\alpha X$ to the Stone--Čech compactification of $D$. Its image is compact and contains the dense subset $X$, so $\\varphi$ is onto $\\alpha X$.

The space is $E = \\varphi^{-1}(X)$, with the subspace topology from $\\beta D$. It is an open subspace of $\\beta D$ containing $D$.

## Description

As an open subspace of a compact Hausdorff space, $E$ is [Hausdorff](t2.md) and [locally compact](locally-compact.md). It contains $D$ as a dense subset, and $\\beta D$ is extremally disconnected, so $E$ is [extremally disconnected](extremally-disconnected.md).

The restriction $\\varphi \\colon E \\to X$ is a continuous surjection, and it is closed: a closed subset of $E$ is the trace of a closed subset $C$ of $\\beta D$, and its image is $\\varphi(C) \\cap X$, where $\\varphi(C)$ is compact and so closed in $\\alpha X$. The diagonal sequence line is [not countably metacompact](../diagonal-sequence-line/countably-metacompact.md), and countable metacompactness passes from a space to its closed continuous images, so $E$ is [not countably metacompact](countably-metacompact.md). Composing $\\varphi$ with the identity of $X$ onto the real line gives a continuous map from $E$ onto $\\mathbb{R}$, so $E$ is [not pseudocompact](pseudocompact.md) and has at least $\\mathfrak{c}$ points, so it does not have [cardinality less than $\\mathfrak{c}$](cardinality-less-than-c.md).
