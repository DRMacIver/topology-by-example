---
property: homeomorphism-fixed-point-property
value: false
when: [origin-kept]
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.not_homeomorphismFixedPointProperty
---
Let $i\in I$ and $f(x)=x+u_i$ for $x\in X=V$. This map has no fixed point and is its own inverse. It is continuous in the product topology. If $F$ has small traces, then so does $f^{-1}(F)$, since $R_s(s_n+v,f^{-1}(F))=R_s(s_n+(v+u_i),F)$. Hence $f$ is a homeomorphism. $\blacksquare$
