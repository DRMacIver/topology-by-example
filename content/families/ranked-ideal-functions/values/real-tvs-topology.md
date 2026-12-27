---
property: real-tvs-topology
value: true
status: lean
lean: TopologyByExample.IdealPoint.System.function_vector
lean_proof: 'by have := h_vector; exact TopologyByExample.IdealPoint.Ranked.family.function_vector'
when: [vector]
---
Use the compatible real vector operations of the target pointwise.
Continuous functions are closed under those operations, which are
continuous in the product topology. $\blacksquare$
