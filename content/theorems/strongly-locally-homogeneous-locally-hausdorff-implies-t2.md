---
name: Locally Hausdorff strongly locally homogeneous spaces are Hausdorff
kind: implication
hypotheses: [strongly-locally-homogeneous, locally-hausdorff]
conclusion: t2
status: lean
lean: TopologyByExample.StrongLocalSeparation.t2_of_locallyHausdorff
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space is [Hausdorff](../properties/t2.md).

## Proof

The space is [T₁](locally-hausdorff-implies-t1.md), hence
[R₀](t1-implies-r0.md). Suppose distinct points $x,y$ have no disjoint open
neighbourhoods. Since they are distinguishable, they lie in a
[clopen hyperconnected component](strong-local-separation-component.md) $C$.

Take an open Hausdorff neighbourhood $U$ of $x$. Then $U\cap C$ is
hyperconnected, since any two nonempty open subsets of it are open in
$C$ and so meet. It is also Hausdorff, hence
[has at most one point](hyperconnected-t2-implies-subsingleton.md).
Thus $\{x\}=U\cap C$ is open. Its complement is open by the T₁ axiom
and contains $y$, a contradiction. $\blacksquare$
