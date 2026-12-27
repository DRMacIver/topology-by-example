---
name: 'Lindelöfness is preserved and reflected'
order: 13
status: lean
lean: TopologyByExample.RankedTrace.lindelof_iff
when: [continuous]
---
## Statement

The extension $L(r)$ is Lindelöf if and only if $X$ is.
There is a [hereditary version](hereditary-covers.md).

## Proof

*From $X$ to the extension.* Given an open cover, apply the
[countable selection](patches.md) with $A=L(r)$.
Each exceptional copy is [homeomorphic to $X$](embedding.md).
Choose countably many more members covering each such copy.

*From the extension to $X$.* Every [copy of $X$](embedding.md)
is closed. $\blacksquare$
