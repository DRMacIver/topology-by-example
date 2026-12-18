---
name: Simple connectivity of rationally acyclic spaces with torsion-free abelian fundamental group
kind: implication
hypotheses: [rationally-acyclic, abelian-fundamental-group, torsion-free-fundamental-group]
conclusion: simply-connected
status: lean
lean: TopologyByExample.simplyConnected_of_rationallyAcyclic_of_abelian_of_torsionFree
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md) space
with [torsion-free](../properties/torsion-free-fundamental-group.md)
[abelian fundamental group](../properties/abelian-fundamental-group.md)
is [simply connected](../properties/simply-connected.md).

## Proof

Let $X$ be such a space. Each integral $1$-cycle bounds a rational
$2$-chain, since $H_1(X;\mathbb Q)=0$. Clearing the finitely many
denominators shows that some positive multiple of the cycle bounds
an integral $2$-chain. Thus $H_1(X;\mathbb Z)$ is a torsion group.

Rational acyclicity includes nonemptiness and path connectedness.
The degree-one Hurewicz theorem therefore identifies $H_1(X;\mathbb Z)$
with the abelianisation of $\pi_1(X)$, which is already abelian.
Hence $\pi_1(X)$ is both torsion and torsion-free, so is trivial.
$\blacksquare$
