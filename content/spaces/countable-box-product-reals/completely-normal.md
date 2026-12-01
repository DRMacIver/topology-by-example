---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_completelyNormal
references:
  - {source: van-douwen-1975-box-products, locator: "Section 2, p. 128", note: "Finite-prefix diagonal method and Katětov corollary, adapted to real coordinates."}
---
## Proof

Let $X$ denote the space. The [strictly positive sequences](results/positive-sequences.md) form an open subset that is not a countable union of closed sets, so $X$ is not perfectly normal.

[Splitting off the first coordinate](results/first-coordinate-split.md) identifies $X$ with $\mathbb R\times X$. If $X$ were completely normal, so would $X\times\mathbb R$ be. The real line has a sequence of distinct points converging to zero, so [Katětov's theorem](../../theorems/katetov-product-not-completely-normal.md) would force $X$ to be perfectly normal, a contradiction.
