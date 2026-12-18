---
name: Scatteredness of private stars
kind: transfer
operator: private-star
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.PrivateStar.scattered_iff
---
## Statement

The [private star](../operators/private-star.md) is scattered
if and only if $X$ is scattered.

## Proof

Suppose $X$ is scattered. A set meeting the open
[private extension](private-extension-scattered.md) has an isolated
point in its trace there, which remains isolated in the set. The only
other nonempty subset is $\{r\}$. Conversely, scatteredness passes
to subspaces. $\blacksquare$
