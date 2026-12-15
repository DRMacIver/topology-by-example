---
name: A space that is a $k_{\omega,1}$-space and submetrizable is pseudonormal
kind: implication
hypotheses:
- k-omega-1-space
- submetrizable
conclusion: pseudonormal
status: lean
lean: TopologyByExample.ForbiddenTriples.T120
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T120 _ _ h1 hn inferInstance)
---
## Statement

If a space $X$ [is a $k_{\omega,1}$-space](../properties/k-omega-1-space.md) and [is submetrizable](../properties/submetrizable.md), then $X$ [is pseudonormal](../properties/pseudonormal.md).

## Proof

$X$ [is functionally Hausdorff](submetrizable-implies-functionally-hausdorff.md), [is Urysohn](functionally-hausdorff-implies-urysohn.md), and [is Hausdorff](urysohn-implies-t2.md). It follows that $X$ [is $k_1$-Hausdorff](t2-implies-k1-hausdorff.md), [is a $k_{\omega,3}$-space](k-omega-1-space-k1-hausdorff-implies-k-omega-3-space.md), and [is normal Hausdorff](k-omega-3-space-implies-normal-hausdorff.md).

It follows that $X$ [is normal](normal-hausdorff-implies-normal.md). Thus $X$ [is pseudonormal](normal-implies-pseudonormal.md). $\blacksquare$

## Examples

* [The two-limit row fan](../spaces/multi-fan/index.md) is a $k_{\omega,1}$-space and is not pseudonormal.
* [The circle](../spaces/circle/index.md) is a $k_{\omega,1}$-space and is submetrizable.
* [Half-disc topology](../spaces/half-disc/index.md) is not pseudonormal and is submetrizable.
