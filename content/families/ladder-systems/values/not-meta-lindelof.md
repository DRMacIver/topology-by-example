---
property: meta-lindelof
when: [unseparated]
value: false
status: lean
lean: TopologyByExample.LadderSystems.Data.metaLindelof_iff
lean_proof: 'fun h ↦ h_unseparated (A.metrizable_iff.mp ((TopologyByExample.LadderSystems.Data.metaLindelof_iff A).mp h))'
---
In a ladder system space the [meta-Lindelöf property](../results/metric.md)
would give [metrizability](not-metrizable.md). $\blacksquare$
