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

There is a closed subspace of $\beta\mathbb N$ which is not extremally disconnected.

## Proof

The principal ultrafilters are isolated points of $\beta\mathbb N$, so their union is open. Its complement, the remainder $\mathbb N^*$, is closed and is [not extremally disconnected](../spaces/stone-cech-remainder/extremally-disconnected.md). $\blacksquare$
