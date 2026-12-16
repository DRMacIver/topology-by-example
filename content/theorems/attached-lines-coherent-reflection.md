---
name: 'The base of a space with attached lines inherits coherence'
kind: transfer
operator: attached-lines
clauses:
  - [~result.coherent, arg1.coherent]
status: lean
lean: TopologyByExample.AttachedLines.coherent
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.AttachedLines.coherent"
---
## Statement

If the space with [attached lines](../operators/attached-lines.md) $L(X)$
is [coherent](../properties/coherent.md), then so is $X$.

## Proof

Write $i$ and $r$ for the [zero section and projection](attached-lines-zero-section.md).
For compact saturated $K,H\subseteq X$, the saturations of $i(K)$
and $i(H)$ are compact, since any open cover of the image covers its
saturation. Their intersection is therefore compact. Its image under
$r$ contains $K\cap H$ and lies in $K\cap H$, since the inverse images
of saturated sets are saturated. Thus $K\cap H$ is compact. $\blacksquare$
