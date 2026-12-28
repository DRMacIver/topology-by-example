---
value: true
status: lean
lean: TopologyByExample.PowerThreshold.compact_countable
lean_proof: TopologyByExample.PowerThreshold.compact_countable (Fin 3)
---
By [submetrizability](submetrizable.md) it
[suffices to rule out a Cantor copy](../../theorems/submetrizable-no-cantor-compact-sets-countable.md).
Such a copy would meet some summand $i$ in a nonempty relatively open
subset of the copy, which contains a Cantor set $K$. Its real projection
is compact and has cardinality $\mathfrak c$, so is fat in dimension
one. Thus it meets $E_i$. The corresponding point of $K$ is isolated,
a contradiction. $\blacksquare$
