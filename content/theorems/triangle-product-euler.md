---
name: Euler characteristic from homology in degrees zero, two and four
kind: general
concerns:
  properties: [cw-complex, compact, path-connected, euler-characteristic-zero]
status: lean
lean: TopologyByExample.TriangleGroups.Dual.Homology.euler
---
## Statement

Let $X$ be a path connected compact CW complex with the
[integral homology conditions](triangle-product-homology.md)
that every group is torsion-free, $H_1=H_3=0$, $H_4\cong\mathbb Z$
and $H_k=0$ for $k>4$. Then
$$
\chi(X)=2+\dim_{\mathbb Q}H_2(X;\mathbb Q).
$$

## Proof

Path connectedness gives $b_0=1$. Since the integral homology groups
are finitely generated, their [ranks](rational-integral-homology-rank.md)
in positive degrees are the corresponding rational Betti numbers.
Only $b_0,b_2,b_4$ can contribute to the alternating sum, with
$b_4=1$. $\blacksquare$
