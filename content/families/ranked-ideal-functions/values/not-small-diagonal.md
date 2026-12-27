---
property: small-diagonal
value: false
status: lean
lean: TopologyByExample.SparseCube.Model.not_small_diagonal
lean_proof: 'by have := TopologyByExample.IdealPoint.Ranked.domain_uncountable; exact (TopologyByExample.IdealPoint.Ranked.family.functionModel G).not_small_diagonal'
---
Pair the identity function with each of its perturbations at a
single label, using the same nonzero value for all perturbations.
Every neighbourhood of the diagonal contains all but finitely many
of these pairs, since near the constant pair it suffices to test
finitely many coordinates. There are uncountably many pairs. $\blacksquare$
