---
name: Local countability in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: locally-countable
status: lean
lean: TopologyByExample.PrivateExtension.locallyCountable_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$
is [locally countable](../properties/locally-countable.md)
if and only if $X$ is.

## Proof

The projection onto $X$ is continuous and each fibre has three points,
so inverse images of countable neighbourhoods are countable
neighbourhoods. Conversely, local countability passes to the
original copy of $X$ by restriction. $\blacksquare$
