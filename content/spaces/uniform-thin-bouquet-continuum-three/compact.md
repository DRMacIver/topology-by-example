---
value: false
status: lean
lean: TopologyByExample.ThinBouquet.Uniform.not_compact
lean_proof: >-
  TopologyByExample.ThinBouquet.Uniform.not_compact
    TopologyByExample.ThinBouquet.allHeights 3
---
The centre has no compact neighbourhood. Suppose such a neighbourhood
contains an open ball of radius $r$ about $o$. Fix a positive $s<r$
less than half the distance between two distinct points of $K$. Cover
the neighbourhood by finitely many open balls of radius $s$. There is
a coordinate in which all their centres take the base value $p(t)$.
By the triangle inequality one of the two chosen points of $K$ is
farther than $s$ from $p(t)$. By connectedness of $K$ there is a
point at distance exactly $s$ from $p(t)$. Using it at the chosen
coordinate gives a point of the neighbourhood outside all the covering
balls. $\blacksquare$
