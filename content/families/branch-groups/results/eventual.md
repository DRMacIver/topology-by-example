---
name: 'Eventually constant branches'
order: 14
status: lean
lean: TopologyByExample.ThinBranch.eventual_listed
---
## Statement

For any nonempty alphabet, the family of all eventually constant
branches admits lists.

## Proof

The branches constant from position $n$ onwards are determined
by their prefixes of length $n+1$. Apply the
[prefix separation criterion](lists.md). $\blacksquare$
