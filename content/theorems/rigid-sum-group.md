---
name: The full group of a finite sum of copies of a rigid space
kind: general
concerns: {properties: [rigid, torsion-homeomorphism-group, abelian-homeomorphism-group]}
status: lean
lean: TopologyByExample.RigidSpace.actionEquiv
---
## Statement

Let $X$ be [rigid](../properties/rigid.md), $I$ finite and discrete,
and $S_I$ the symmetric group on $I$. The full homeomorphism group
of $X\times I$ is isomorphic to the group of locally constant
functions $X\to S_I$ under pointwise multiplication.

## Proof

By the [orbit description](rigid-sum-orbits.md) each homeomorphism
acts by some permutation $\sigma_x$ on the fibre over $x$. For each
$i\in I$ the map $x\mapsto\sigma_x(i)$ is continuous by restriction
to the $i$th copy followed by projection. It is thus locally constant.
Intersecting the finitely many neighbourhoods on which these values
are constant shows that $x\mapsto\sigma_x$ is locally constant.

Conversely every such function gives a homeomorphism by
$(x,i)\mapsto(x,\sigma_x(i))$. Its inverse uses the locally constant
function $x\mapsto\sigma_x^{-1}$. Composition corresponds to pointwise
multiplication, as required. $\blacksquare$
