---
name: Torsion-free homology of compact connected aspherical CW-complexes with abelian fundamental group
kind: implication
hypotheses: [cw-complex, compact, connected, aspherical, abelian-fundamental-group]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CWComplexes.cw_abelian_aspherical_torsionFreeHomology
---
## Statement

Every [compact](../properties/compact.md) [connected](../properties/connected.md)
[aspherical](../properties/aspherical.md) [CW-complex](../properties/cw-complex.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md) has
[torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

The empty space has zero homology in every degree. In the nonempty case the space
[has the homotopy type of a torus](cw-abelian-aspherical-torus.md). Starting with
a point, each successive product with a circle replaces $H_k$ by
$H_k\oplus H_{k-1}$ by the Künneth formula, taking $H_{-1}=0$.
Thus the homology groups remain free abelian. $\blacksquare$
