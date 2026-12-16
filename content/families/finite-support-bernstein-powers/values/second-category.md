---
property: second-category
value: false
status: lean
when: [uncountable]
lean: TopologyByExample.FiniteBernsteinPower.meagre
lean_proof: "not_not.mpr (TopologyByExample.FiniteBernsteinPower.meagre (ι := I))"
---
A coordinate projection onto [Bernstein’s connected set](../../../spaces/bernstein-connected-set/index.md)
is continuous and open. Indeed, the image of a nonempty basic
neighbourhood is just its restriction on that coordinate, or all of
$B$ if unrestricted. Pulling back a countable nowhere dense cover
of $B$ therefore gives a countable nowhere dense cover of the power. $\blacksquare$
