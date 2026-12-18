---
name: Countable metacompactness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.PrivateStar.countablyMetacompact_iff
---
## Statement

The [private star](../operators/private-star.md) is countably metacompact
if and only if $X$ is countably metacompact.

## Proof

Suppose $X$ is countably metacompact. A countable open cover
restricts to one of the open
[private extension](private-extension-countably-metacompact.md).
Adjoin $R$ to a point-finite open refinement there. This covers the
root and keeps the refinement point-finite, since $R$ lies in every
neighbourhood of $r$. Conversely, lift a countable open cover of $X$
to open sets in the star and add the open complement of $X$. Restrict
a point-finite open refinement to $X$. $\blacksquare$
