---
property: completely-normal
when: [large-sample]
value: false
status: lean
lean: TopologyByExample.FibrePatches.Carrier.not_completely_normal
lean_proof: 'TopologyByExample.FibrePatches.Carrier.not_completely_normal D h_large_sample'
---
Complete normality would pass to the given separable subspace.
For its discrete subset $S$ of cardinality $\mathfrak c$ the
[Jones inequality](../../../theorems/jones-lemma-completely-normal-separable.md)
would then give $2^{|S|}\le\mathfrak c$, contradicting Cantor's theorem. $\blacksquare$
