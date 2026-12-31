---
value: true
status: lean
lean: TopologyByExample.SevenSphere.admitsHSpaceStructure
---
Identify $\mathbb R^8$ with pairs of quaternions and use the octonion
multiplication
$$
(a,b)(c,d)=(ac-\bar d b,\;da+b\bar c).
$$
This real bilinear map is continuous and has two-sided identity $(1,0)$.
It preserves the unit sphere because
$$
|ac-\bar d b|^2+|da+b\bar c|^2=(|a|^2+|b|^2)(|c|^2+|d|^2).
$$
Indeed the cross terms cancel since
$\operatorname{Re}(ac\bar b d)=\operatorname{Re}(dac\bar b)$, by cyclic
invariance of the real part of a quaternion product. Thus the restricted
multiplication has the required unit homotopies, both constant in time.
$\blacksquare$
