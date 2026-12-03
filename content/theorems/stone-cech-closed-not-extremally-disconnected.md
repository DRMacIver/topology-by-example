---
name: A closed subspace of βℕ that is not extremally disconnected
kind: general
status: lean
lean: TopologyByExample.StoneCechNaturals.exists_closed_not_extremallyDisconnected
references:
- source: gillman-jerison
  locator: Problem 6R.1
concerns:
  spaces: [stone-cech-naturals, stone-cech-remainder]
---
## Statement

There is a closed subspace of [$\beta\mathbb{N}$](../spaces/stone-cech-naturals/index.md) that is not [extremally disconnected](../properties/extremally-disconnected.md).

## Proof

The principal ultrafilters are isolated points of $\beta\mathbb{N}$, so their union is open. Its complement, the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\mathbb{N}^*$, is closed in $\beta\mathbb{N}$ and is [not extremally disconnected](../spaces/stone-cech-remainder/extremally-disconnected.md). $\blacksquare$
