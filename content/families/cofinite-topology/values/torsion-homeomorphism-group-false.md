---
property: torsion-homeomorphism-group
value: false
when: [infinite]
status: lean
lean: TopologyByExample.CofiniteTopology.not_torsionHomeomorphismGroup
---
For infinite $X$, choose distinct points $x_i$ indexed by $i \in \mathbb{Z}$. Send $x_i$ to $x_{i+1}$ and fix all remaining points. This permutation is a homeomorphism since it preserves finite complements in both directions, and no positive iterate fixes $x_0$. $\blacksquare$
