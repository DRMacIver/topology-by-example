---
name: 'Hereditary Lindelöfness is preserved and reflected'
order: 14
status: lean
lean: TopologyByExample.RankedTrace.hl_iff
when: [continuous]
---
## Statement

The extension $L(r)$ is hereditarily Lindelöf if and only if $X$ is.

## Proof

*From $X$ to the extension.* For a subspace $A$ apply the
[countable selection](patches.md) to any cover by ambient open sets.
Cover the part of $A$ on each exceptional [copy of $X$](embedding.md)
by countably many further members.

*From the extension to $X$.* Restrict to one [copy](embedding.md). $\blacksquare$
