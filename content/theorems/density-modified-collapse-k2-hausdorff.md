---
name: The compact coincidence test after density modification of a quotient
kind: general
concerns:
  properties: [compact, t2, sequential, k2-hausdorff, has-isolated-point]
status: lean
lean: TopologyByExample.DensityCollapse.kTwoHausdorff
references:
  - {source: lattenero-reentry, locator: "Definition 5.1", note: Construction}
---
## Statement

Let $Z$ be [compact](../properties/compact.md),
[Hausdorff](../properties/t2.md) and [sequential](../properties/sequential.md)
with no isolated points. For closed $A\subseteq Z$ collapse $A$
to one point, with quotient map $q$. Keep the open sets $U$
of the quotient for which $q^{-1}(U)$ is dense whenever $U$
contains the collapsed point. For $A=\varnothing$ use the original
topology on $Z$. The resulting space is
[$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The ordinary quotient is compact and sequential. Indeed every
sequentially closed set pulls back to a sequentially closed set,
hence a closed set. The quotient map is closed since the saturation
of a closed set $C$ is $C$ or $C\cup A$. The quotient is Hausdorff.
Separate two distinct fibres by disjoint open neighbourhoods in
$Z$. For each neighbourhood $V$ the points with fibre contained in
$V$ form the open complement of $q(Z\setminus V)$, giving the
required separation.

The retained sets form a topology since any two dense open sets
have dense intersection. Let $D$ be a countable closed set in the
ordinary quotient. If $D$ contains the collapsed point its complement
is retained. Otherwise $q^{-1}(D)$ is countable, since the fibres over
$D$ are singletons. Each such singleton is nowhere dense, so Baire's
theorem gives empty interior of their union. Again the complement
of $D$ survives.

The identity back to the ordinary quotient now satisfies the
[countable closed set test](countable-closed-test-k2-hausdorff.md).
Indeed the ordinary quotient is compact Hausdorff, so every closed
subset is compact and the coincidence sets are closed. $\blacksquare$
