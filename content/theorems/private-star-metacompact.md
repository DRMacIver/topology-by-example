---
name: Metacompactness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: metacompact
status: lean
lean: TopologyByExample.PrivateStar.metacompact_iff
---
## Statement

The [private star](../operators/private-star.md) is metacompact
if and only if $X$ is metacompact.

## Proof

Suppose $X$ is metacompact. Restrict an open cover to the open
[private extension](private-extension-metacompact.md) and take a
point-finite open refinement there. Adjoin $R$, which lies in any
cover member containing $r$. This gives a point-finite open refinement
on the star. Conversely, metacompactness passes to the closed copy of $X$
by adding its complement to an open cover lifted to the star and
restricting the refinement. $\blacksquare$
