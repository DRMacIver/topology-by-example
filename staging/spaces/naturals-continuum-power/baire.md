---
value: true
status: lean
lean: TopologyByExample.NaturalsContinuumPower.baireSpace
---
Let $U_n$ be dense open sets and $O$ a nonempty open set. Choose a nonempty finite-coordinate cylinder $C_0\subseteq O$. Recursively, density and openness give a nonempty finite-coordinate cylinder $C_{n+1}\subseteq C_n\cap U_n$.

These cylinders have a common point. For each coordinate restricted by at least one cylinder, choose the value prescribed by any such cylinder. The choice is consistent: if two cylinders restrict a coordinate, any later cylinder lies in both and has a point, so their prescribed values agree. Set all remaining coordinates to zero. The resulting function belongs to every cylinder, hence to $O\cap\bigcap_n U_n$. Thus the intersection of the dense open sets is dense. $\blacksquare$
