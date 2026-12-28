---
name: Nonisolated points in submaximal spaces of countable extent
kind: general
concerns:
  properties: [submaximal, countable-extent]
status: lean
lean: TopologyByExample.SubmaximalSpace.countable_nonisolated
---
## Statement

In a [submaximal](../properties/submaximal.md) space of
[countable extent](../properties/countable-extent.md) only countably
many points are nonisolated.

## Proof

Every uncountable subset has nonempty interior. Indeed, if $A$
has empty interior, the complement of each subset of $A$ is dense
and therefore open. Thus $A$ is closed and discrete, hence countable.

Suppose the set $D$ of nonisolated points were uncountable. Since
$|D\times D|=|D|$, we could partition $D$ into uncountably many
uncountable sets. Choose one interior point of each set. The
chosen points form an uncountable discrete subspace, so their set
has nonempty interior. Any chosen point in that interior is
isolated in the whole space, a contradiction. $\blacksquare$
