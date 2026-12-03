---
name: Bing’s collectionwise-normal Moore-space theorem
kind: general
status: lean
lean: TopologyByExample.metrizableSpace_of_collectionwiseNormal_development
references:
  - {source: bing-1951-metrization, locator: "Theorem 10, p. 182"}
---
## Statement

Every [collectionwise-normal](fully-t4-implies-collectionwise-normal.md) [T₁](../properties/t1.md) space admitting a [development](development-discrete-closed-refinements.md) is [metrizable](../properties/metrizable.md). In particular, every collectionwise-normal Moore space is metrizable, where a *Moore space* is a [regular](../properties/regular.md) T₁ space with a development.

## Proof

Applying collectionwise normality to any pair of disjoint closed sets shows that the space is normal, and a normal T₁ space is regular. The development therefore yields a [$\sigma$-discrete base](collectionwise-normal-development-sigma-discrete-base.md). Since the space is regular and T₁ (hence T₀), [Bing's $\sigma$-discrete metrization theorem](bing-sigma-discrete-metrization.md) implies that it is metrizable. $\blacksquare$
