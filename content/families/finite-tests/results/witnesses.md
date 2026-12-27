---
name: 'Witnessing the cuts of the tips'
order: 22
when: [universal]
status: lean
lean: TopologyByExample.FiniteTests.Data.witnesses
---
## Statement

Suppose every cut can be read by one test. The family of functions
$f_i(y)=V(y,\{i\},0)$, indexed by $i\in I$, witnesses the
[normality of the tips](../../../theorems/tall-test-matrices.md).
Each function assigns an open neighbourhood meeting the tips
only at its argument, and for every cut one of the functions
gives disjoint open unions on opposite sides.

## Proof

The first assertion follows from the definition of a
[finite test space](../index.md). For a cut read by $i$, any
two tips on opposite sides give different answers at $i$.
Their assigned neighbourhoods are disjoint by the
[conflict criterion](conflicts.md). $\blacksquare$
