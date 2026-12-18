---
name: Finite torsion-free fundamental groups are abelian
kind: implication
hypotheses: [finite-fundamental-group, torsion-free-fundamental-group]
conclusion: abelian-fundamental-group
status: lean
lean: TopologyByExample.LocalHomotopy.abelian_of_finite_torsionFree
---
## Statement

If every fundamental group of $X$ is [finite](../properties/finite-fundamental-group.md)
and [torsion-free](../properties/torsion-free-fundamental-group.md),
then every fundamental group of $X$ is [abelian](../properties/abelian-fundamental-group.md).

## Proof

Fix $x\in X$. Each element of $\pi_1(X,x)$ has finite order by finiteness
and hence equals the identity by torsion-freeness. Thus any two elements commute. $\blacksquare$
