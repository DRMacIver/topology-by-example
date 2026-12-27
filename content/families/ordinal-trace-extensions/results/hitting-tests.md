---
name: 'Three tests for an ordinary remainder'
order: 8
when: [hitting]
status: lean
lean: TopologyByExample.CompactTraces.OrdinalData.hitting_test
---
## Statement

Suppose the traces are hitting. Each of the following conditions
is equivalent to the ordinal part having the ordinary topology.

* Normality of $Y$.
* Countable paracompactness of $Y$.
* Countable compactness of $Y$.

## Proof

*From the ordinary topology.* The space is
[normal](../values/normal.md) and
[countably paracompact](../values/countably-paracompact.md).
The [compactness test](countably-compact.md) gives countable compactness.

*To the ordinary topology.* The extension is
[pseudocompact](pseudocompactness.md),
[Hausdorff](../values/t2.md) and
[completely regular](../../../theorems/zero-dimensional-implies-completely-regular.md)
by its [clopen base](../values/zero-dimensional.md).
Either [normality](../../../theorems/normal-pseudocompact-r0-implies-countably-compact.md)
or [countable paracompactness](../../../theorems/pseudocompact-countably-paracompact-countably-compact.md)
therefore gives countable compactness.
The [compactness test](countably-compact.md) forces the ordinary topology. $\blacksquare$
