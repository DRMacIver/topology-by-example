---
value: true
status: lean
lean: TopologyByExample.BelowMeasurable.double_power
lean_proof: >-
  TopologyByExample.BelowMeasurable.double_power (by
    rw [← Cardinal.mk_congr (CofiniteTopology.of (X := Set (Set ℝ))),
      Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real])
---
The underlying set has cardinality $2^{2^{\mathfrak c}}$. Since
$\mathfrak c=2^{\aleph_0}$, the
[power set argument](../../theorems/cardinality-at-most-2-to-c-implies-below-measurable.md)
applied three times to the natural numbers shows that every countably
complete ultrafilter on this set is principal. $\blacksquare$
