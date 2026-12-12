---
name: Products of two weak Hausdorff spaces are weak Hausdorff
kind: transfer
operator: product
rule: all-implies
property: weak-hausdorff
status: lean
lean: TopologyByExample.weakHausdorff_prod
---
## Statement

The product of two [weak Hausdorff](../properties/weak-hausdorff.md) spaces is weak Hausdorff.

## Proof

Let $f = (u,v) : K \to X \times Y$ be continuous with $K$ compact Hausdorff,
and let $(x,y)$ lie outside the image. The fibres $u^{-1}(\{x\})$ and
$v^{-1}(\{y\})$ are disjoint and closed, since the factors are T₁.
By normality of $K$ there are disjoint open sets $U,V$ containing the
respective fibres.

The sets $u(K \setminus U)$ and $v(K \setminus V)$ are closed, being
continuous images of compact Hausdorff spaces in weak Hausdorff spaces.
The product of their complements is a neighbourhood of $(x,y)$ missing
the image of $f$, since its preimage lies in $U \cap V$. $\blacksquare$
