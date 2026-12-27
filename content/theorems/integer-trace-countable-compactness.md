---
name: 'Countable compactness from compact lifts'
kind: general
concerns:
  properties: [countably-compact, compact-open-basis, t2]
status: lean
lean: TopologyByExample.MooreTraces.Data.countably_compact_iff_hits
---
## Statement

For an [integer trace extension](../families/moore-trace-extensions/index.md)
over a compact open base of a [Hausdorff](../properties/t2.md) space
$X$, the extension is [countably compact](../properties/countably-compact.md)
if and only if $X$ is countably compact and each infinite set of
integers meets some trace infinitely often.

## Proof

*Sufficiency.* An infinite set meeting $X$ infinitely often
has an accumulation point there by
[countable compactness](countably-compact-implies-limit-point-compact.md).
Otherwise the set contains infinitely many integers,
infinitely many of them in a single trace. They have an
accumulation point in its [compact lift](../families/moore-trace-extensions/results/piece.md).
The extension is [Hausdorff](../families/moore-trace-extensions/values/t2.md),
so [limit point compactness suffices](t1-limit-point-compact-implies-countably-compact.md).

*Necessity.* Countable compactness descends to the
[closed copy of $X$](../families/moore-trace-extensions/results/embedding.md)
and [implies pseudocompactness](countably-compact-implies-pseudocompact.md).
The [pseudocompactness criterion](integer-trace-pseudocompactness.md)
supplies the required intersections. $\blacksquare$
