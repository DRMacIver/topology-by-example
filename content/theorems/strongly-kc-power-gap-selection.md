---
name: 'Compact subspaces of strongly KC spaces when $\mathfrak c<2^{\mathfrak t}$'
kind: general
concerns:
  properties: [compact, strongly-kc, sequentially-compact]
status: lean
lean: TopologyByExample.CompactSplitting.seqCompact_of_strongKC
---
## Statement

Suppose $\mathfrak c<2^{\mathfrak t}$, where $\mathfrak t$ is the
[tower number](../axioms/tower-number-aleph-one.md).
Every [compact](../properties/compact.md)
[strongly KC](../properties/strongly-kc.md) space is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(x_n)$ be a sequence. Its range lies in a
[countably compact subset of size at most the continuum](small-countably-compact-sets.md).
This subset is closed by the strongly KC property, hence compact.
It has fewer than $2^{\mathfrak t}$ points, so the
[carrier bound](compact-carrier-tree-bound.md) gives a convergent
subsequence there. $\blacksquare$
