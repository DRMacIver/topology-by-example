---
property: hereditarily-realcompact
value: false
status: lean
lean: TopologyByExample.SparseCube.Model.not_hereditary
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact (TopologyByExample.IdealPoint.Ranked.family.functionModel G).not_hereditary'
---
The [subspace of singletons and pairs](not-completely-normal.md)
also [fails realcompactness](../../bounded-finite-subsets/values/realcompact.md). $\blacksquare$
