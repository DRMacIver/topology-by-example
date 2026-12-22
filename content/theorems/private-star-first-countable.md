---
name: First countability of private stars
kind: transfer
operator: private-star
rule: iff-all
property: first-countable
status: lean
lean: TopologyByExample.PrivateStar.firstCountable_iff
---
## Statement

The [private star](../operators/private-star.md) is first countable
if and only if $X$ is first countable.

## Proof

A countable neighbourhood basis in the open
[private extension](private-extension-first-countable.md) remains
one in the star. At $r$ the single set $R$ suffices. Conversely,
first countability passes to the subspace $X$. $\blacksquare$
