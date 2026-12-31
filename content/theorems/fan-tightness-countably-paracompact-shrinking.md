---
name: 'When closures of shrinking sets shrink to the same point'
kind: general
concerns:
  properties: [countably-paracompact, countable-fan-tightness, weak-hausdorff, unique-sequential-limits]
status: lean
lean: TopologyByExample.FanTightness.ClosedSequences.shrinking
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md)
with [countable fan tightness](../properties/countable-fan-tightness.md).
Assume each converging sequence with its limit is closed.
Suppose the sets $D_n$ decrease and every neighbourhood of $x$
contains all sufficiently late $D_n$. Then the same is true of
$\overline{D_n}$.

## Proof

For an open neighbourhood $U$ of $x$, consider
$E_n=\overline{D_n}\setminus U$. These are decreasing closed sets
and have empty intersection by the
[closure test for fan tightness](fan-tightness-shrinking-closures.md).
[Countable paracompactness](countably-paracompact-shrinking-closed-subsets.md)
gives $E_n=\varnothing$ for some $n$. Then $\overline{D_m}\subseteq U$
for all $m\ge n$. $\blacksquare$
