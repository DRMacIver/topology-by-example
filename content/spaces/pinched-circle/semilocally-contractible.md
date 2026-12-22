---
value: true
status: lean
lean: TopologyByExample.EarringTorus.PinchedCircle.semiContractible
---
Use the [collar deformation](../earring-torus/semilocally-contractible.md)
with the original circle in place of the four-block complex.
Explicitly, at time $u\in I$ rotate the collar by $c(r,t)\mapsto c(r,t+ur)$,
reading angles modulo one. Move $d(t,z)$ to $d(t+u,z)$ until $t+u=1$
and thereafter to $b(t+u-1)$. The two formulas agree at the pinch.
Then decrease $v$ from one to zero, sending $c(r,t)$ to $c(vr,t+vr)$
and $d(t,z)$ to $c(v,t+v)$. Both stages fix the original circle.
They respect all identifications and are continuous by pasting on the
summands and passing to the quotient, which remains a quotient after
taking the product with $I$.

This deforms the identity to $p$ viewed as a self-map. For each point
choose an open arc containing its projection. The deformation on the
inverse image of the arc followed by a contraction of the arc contracts
the inclusion of this neighbourhood. $\blacksquare$
