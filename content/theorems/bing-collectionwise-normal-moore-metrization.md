---
name: Bing’s collectionwise-normal Moore-space theorem
kind: general
status: lean
lean: TopologyByExample.metrizableSpace_of_collectionwiseNormal_development
references:
  - {source: bing-1951-metrization, locator: "Theorem 10, p. 182"}
---
## Statement

Every collectionwise-normal T₁ space admitting a
[development](development-discrete-closed-refinements.md) is metrizable.
In particular, every collectionwise-normal Moore space is metrizable,
where a *Moore space* is a regular T₁ space with a development.

## Proof

Collectionwise normality implies normality, so the T₁ hypothesis makes
the space regular. The development gives a
[sigma-discrete basis](collectionwise-normal-development-sigma-discrete-base.md).
Apply [Bing's basis criterion](bing-sigma-discrete-metrization.md).
$\blacksquare$
