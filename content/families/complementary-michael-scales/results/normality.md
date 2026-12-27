---
name: 'Infinite powers fail normality'
order: 9
status: lean
lean: TopologyByExample.MichaelScale.Pair.not_normal
---
## Statement

No infinite power of either factor is normal.

## Proof

The factor is [nonmetrizable](bounds.md) and
[submetrizable](../values/submetrizable.md), so it cannot be
countably compact. Its infinite powers contain a
[closed copy of its product with Baire space](../../michael-scale-powers/results/closed.md).
The latter product [fails normality](../../michael-scale-powers/results/normal.md). $\blacksquare$
