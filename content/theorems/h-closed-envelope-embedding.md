---
name: A closed copy of every Tychonoff space in an H-closed space
kind: transfer
operator: h-closed-envelope
clauses:
  - [~arg1.tychonoff-space, ~result.countably-metacompact, arg1.countably-metacompact]
status: lean
lean: TopologyByExample.HClosedEnvelope.countablyMetacompact
---
## Statement

If $X$ is [Tychonoff](../properties/tychonoff-space.md) and its
[refined Stone–Čech product](../operators/h-closed-envelope.md) is
[countably metacompact](../properties/countably-metacompact.md), then $X$
is countably metacompact.

## Proof

The map $x\mapsto(\eta(x),\infty)$ embeds $X$ in the ordinary product,
since the Stone–Čech map $\eta$ embeds every Tychonoff space. The refinement
declares precisely the complement of the image open, leaving the induced
topology on the image unchanged. Thus $X$ is a closed subspace.
For nonempty $X$, a countable open cover of it extends to one of the whole space by adjoining
the complement to open representatives of the members. Restrict a point-finite
open refinement to the closed subspace. The empty space is countably metacompact trivially. $\blacksquare$
