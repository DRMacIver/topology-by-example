---
name: Regular scattered sequentially discrete spaces are strongly KC
kind: implication
hypotheses: [regular, scattered, sequentially-discrete]
conclusion: strongly-kc
status: lean
lean: TopologyByExample.stronglyKC_regular_scattered
---
## Statement

Every [regular](../properties/regular.md) [scattered](../properties/scattered.md)
[sequentially discrete](../properties/sequentially-discrete.md) space is
[strongly KC](../properties/strongly-kc.md).

## Proof

Each countably compact subset is [sequentially compact](countably-compact-regular-scattered-implies-sequentially-compact.md).
If it were infinite, a sequence of distinct points in it would have a convergent
subsequence, contrary to sequential discreteness. Thus it is finite and closed,
since sequential discreteness implies $T_1$ by considering constant sequences.
$\blacksquare$
