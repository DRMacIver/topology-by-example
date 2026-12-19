---
name: "Integral homology of compact Hausdorff spaces locally without circles"
kind: general
concerns: {properties: [compact, t2, torsion-free-homology], spaces: [circle]}
status: lean
lean: TopologyByExample.CurveHomology.of_local
---
## Statement

Let $Y$ be a compact Hausdorff space in which each point has a
neighbourhood containing no simple closed curve. Then $Y$ has
[torsion-free integral homology](../properties/torsion-free-homology.md),
and $H_i(Y;\mathbb Z)=0$ for every $i\ge 2$.

## Proof

Take a finite open cover by sets containing no circle. Such a set has
[zero positive homology](no-circle-positive-homology.md), as does each
of its subspaces. Add these open sets one at a time.

If $V$ is the next set and $U$ the union so far, then $U\cap V$ has
zero positive homology. Thus
[torsion-freeness passes to the union](open-cover-torsion-free-homology.md).
For $i\ge2$ the Mayer–Vietoris sequence gives a surjection
$$
H_i(U;\mathbb Z)\oplus H_i(V;\mathbb Z)\longrightarrow H_i(U\cup V;\mathbb Z)
$$
since $H_{i-1}(U\cap V;\mathbb Z)=0$. By induction its domain is zero.
$\blacksquare$
