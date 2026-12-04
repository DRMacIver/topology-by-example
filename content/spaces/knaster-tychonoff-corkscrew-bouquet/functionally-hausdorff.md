---
value: false
status: lean
lean: TopologyByExample.KnasterTychonoffCorkscrewBouquet.not_functionallyHausdorffSpace
---
## Proof

Suppose that $B(D)$ were functionally Hausdorff. For any distinct $x, y \in D$, we have $\beta(x) \ne \beta(y)$, so there would exist a continuous function $f : B(D) \to \mathbb{R}$ with $f(\beta(x)) \ne f(\beta(y))$. The composition $f \circ \beta : D \to \mathbb{R}$ would then be continuous and separate $x$ from $y$, making the Tychonoff corkscrew functionally Hausdorff, which contradicts that [the Tychonoff corkscrew is not functionally Hausdorff](../tychonoff-corkscrew/functionally-hausdorff.md). $\blacksquare$
