---
property: countably-paracompact
value: false
status: lean
lean: TopologyByExample.FiniteLevels.Point.not_countablyParacompact
lean_proof: 'TopologyByExample.FiniteLevels.Point.not_countablyParacompact h_positive h_several'
when: [several, positive]
---
Partition the [vertices](pseudonormal.md) into countably infinitely
many uncountable pieces. The tails form a decreasing
sequence of closed sets with empty intersection. Enlarge each
tail to an open set. The closure of every enlargement contains
all but countably many vertices. There is therefore a vertex in
all the closures, contrary to the
[decreasing closed set criterion](../../../theorems/countably-paracompact-decreasing-closed-sets.md).
$\blacksquare$
