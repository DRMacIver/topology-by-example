---
property: almost-p-space
value: false
when: [infinite]
status: lean
lean: TopologyByExample.MartinPower.split_no_almost
lean_proof: 'TopologyByExample.MartinPower.split_no_almost A I'
---
Choose distinct $a,b\in X$ and distinct $i_n\in I$ for
$n\in\mathbb N$. The tuples satisfying $x_{i_n}\ne b$ for every
$n$ form a $G_\delta$ set containing the constant $a$ tuple.
Each nonempty basic open box leaves some $i_n$ unrestricted,
so it contains a tuple taking value $b$ there. Thus this
$G_\delta$ set has empty interior. $\blacksquare$
