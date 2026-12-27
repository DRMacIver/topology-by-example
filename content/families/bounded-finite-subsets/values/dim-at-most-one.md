---
property: dim-at-most-one
value: true
status: lean
lean: TopologyByExample.FiniteLevels.Point.pairs_dim
lean_proof: 'TopologyByExample.FiniteLevels.Point.pairs_dim h_onepair'
when: [onepair]
---
At each singleton choose one covering set and intersect it with
the star of that singleton. Take unions according to the chosen
index. Each pair is in at most two of these open sets, one for
each element, and each singleton is in just one. Add each uncovered
pair to a single covering set containing it, retaining openness
since pairs are isolated. This gives an open shrinking of order
at most two. $\blacksquare$
