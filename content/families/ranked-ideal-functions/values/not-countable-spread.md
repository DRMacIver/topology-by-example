---
property: countable-spread
value: false
status: lean
lean: TopologyByExample.SparseCube.Model.not_spread
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact (TopologyByExample.IdealPoint.Ranked.family.functionModel G).not_spread'
---
Take the functions with a single nonzero difference coordinate of
fixed value. Each is isolated among them by testing that coordinate,
so they form a discrete subspace of cardinality $\mathfrak c$. $\blacksquare$
