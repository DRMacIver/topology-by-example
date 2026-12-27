---
name: 'Fulfilling the requests'
order: 8
status: lean
lean: TopologyByExample.TwinPatches.scheduled_rich
---
## Statement

There is a rich system of paired patches.

## Proof

Use the [fresh codes](scheduling.md). At $a_d$ for every eligible
request use its [two sequences of children](branches.md). At all
other codes, including the reserved $r_d$, take no children.
A child with children of its own has a strictly earlier stage,
so descent is well founded. Form the [recursive patches](patches.md).

Each chosen sequence lies in its parent's patch and its codes
converge to the central code. By the [patch embedding](sheets.md)
it converges to that parent. The labels have the common limit
chosen when the two sequences were formed, and no child has the
parent's code. Thus the request has paired limits. $\blacksquare$
