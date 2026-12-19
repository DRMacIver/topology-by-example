---
name: Finitely generated homology of aspherical spaces with finitely generated torsion-free abelian fundamental group
kind: implication
hypotheses: [path-connected, aspherical, abelian-fundamental-group, finitely-generated-fundamental-group, torsion-free-fundamental-group]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.AveragedCones.fg_homology
---
## Statement

Every [path connected](../properties/path-connected.md)
[aspherical](../properties/aspherical.md) space with
[finitely generated](../properties/finitely-generated-fundamental-group.md)
[torsion-free](../properties/torsion-free-fundamental-group.md)
[abelian](../properties/abelian-fundamental-group.md) fundamental group
has [finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

If $X$ is empty, all its homology groups vanish. Otherwise
$H_0(X;\mathbb Z)\cong\mathbb Z$. Apply the
[binomial cycle theorem](aspherical-abelian-binomial-cycles.md)
with multiplier one. It gives an integer $r\ge 0$ such that in
every degree $n>0$ the integral homology group has a basis of
$\binom rn$ elements. These bases are finite and are empty for
$n>r$. $\blacksquare$
