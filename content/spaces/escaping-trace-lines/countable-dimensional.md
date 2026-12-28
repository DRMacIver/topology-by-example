---
value: true
status: lean
lean: TopologyByExample.EscapingTraces.Data.dimension_iff
lean_proof: '(TopologyByExample.EscapingTraces.Data.dimension_iff (TopologyByExample.EscapingTraces.lines required_pos_ch)).mpr TopologyByExample.EscapingTraces.lines_dimension'
---
In the original space $D\times\mathbb R$, cover each line by
the rational and irrational parts. In either part the intervals
with endpoints in the other part form a clopen base. Taking
the union of each kind of part over the discrete labels gives
two zero-dimensional subspaces covering the sum. Now apply
[preservation of countable dimension](../../families/escaping-trace-extensions/results/dimension.md). $\blacksquare$
