---
name: Abelian homeomorphism groups of R₀ spaces with no closed point have exponent dividing two
kind: implication
hypotheses: [r0, abelian-homeomorphism-group, ~has-closed-point]
conclusion: torsion-homeomorphism-group
status: lean
lean: TopologyByExample.HomeoGroups.torsion_of_r0_abelian_noClosed
---
## Statement

If an [R₀](../properties/r0.md) space with no
[closed point](../properties/has-closed-point.md) has an
[abelian homeomorphism group](../properties/abelian-homeomorphism-group.md),
every homeomorphism squares to the identity. In particular, the group is
[torsion](../properties/torsion-homeomorphism-group.md).

## Proof

For each $x$ choose a point $y\ne x$ in the closure of $\{x\}$.
The R₀ axiom gives $x$ and $y$ identical open neighbourhoods, so
the transposition $(x\ y)$ is a homeomorphism. Every homeomorphism
commutes with this transposition and hence preserves its support
$\{x,y\}$. Its square therefore fixes $x$. $\blacksquare$
