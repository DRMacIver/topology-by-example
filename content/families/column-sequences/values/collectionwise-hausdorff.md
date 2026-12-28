---
property: collectionwise-hausdorff
when: [finite-separation]
value: true
status: lean
lean: TopologyByExample.ColumnSequences.Data.collectionwiseHausdorff_iff
lean_proof: '(TopologyByExample.ColumnSequences.Data.collectionwiseHausdorff_iff A).mpr h_finite_separation'
---
A closed discrete set meets each compact column in a finite set,
so the [finite selections](../results/collectionwise-hausdorff.md)
suffice to separate its points. $\blacksquare$
