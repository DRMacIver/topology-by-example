---
name: 'Sequentially discrete monotonically normal spaces are strongly KC'
kind: implication
hypotheses: [monotonically-normal, sequentially-discrete]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.AlphaMonotone.stronglyKC
---
## Statement

Every [sequentially discrete](../properties/sequentially-discrete.md)
[monotonically normal](../properties/monotonically-normal.md)
space is [strongly KC](../properties/strongly-kc.md).

## Proof

Each countably compact subspace is
[monotonically normal](subspace-monotonically-normal.md), so it is
[sequentially compact](monotonically-normal-countably-compact-imply-sequentially-compact.md).
It inherits sequential discreteness since every sequence converging
in the subspace converges in the ambient space. It is therefore
[finite](sequentially-discrete-sequentially-compact-implies-finite.md),
hence closed by the $T_1$ property. $\blacksquare$
