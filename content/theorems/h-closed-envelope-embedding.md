---
name: A closed copy of every Tychonoff space in an H-closed space
kind: general
concerns:
  operators: [h-closed-envelope]
  properties: [tychonoff-space, h-closed]
status: lean
lean: TopologyByExample.HClosedEnvelope.closed_base
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md), the canonical map
$x\mapsto(\eta(x),\infty)$ is a closed embedding of $X$ into its
[refined Stone–Čech product](../operators/h-closed-envelope.md).

## Proof

The map $x\mapsto(\eta(x),\infty)$ embeds $X$ in the ordinary product,
since the Stone–Čech map $\eta$ embeds every Tychonoff space. The product
topology together with the complement of this image generates the refined
topology. Thus the subspace topology on the image is unchanged. Hence $X$ is a closed subspace. $\blacksquare$
