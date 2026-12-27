---
property: completely-normal
when: [carrier]
value: true
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.completely_normal
lean_proof: 'by obtain ⟨A, hA⟩ := h_carrier; exact hA.completely_normal'
---
The [carrier](../results/carrier.md) is a subspace of
the [completely normal ordinal space](../../../theorems/linearly-orderable-implies-completely-normal.md)
and its complement is discrete. Their
[sum is completely normal](../../../theorems/sum-completely-normal.md). $\blacksquare$
