---
name: The remainder is a zero-set
status: lean
lean: TopologyByExample.GillmanJerisonLambda.exists_remainder_zeroSet
references:
- source: gillman-jerison
  locator: 6P.2, p. 97
---
## Statement

There is a continuous $f:\Lambda\to\mathbb R$ with $f^{-1}(\{0\})=\Lambda\setminus\mathbb R$.

## Proof

The real image in $\beta\mathbb R$ is open and is the union of countably many compact interval images. Its complement is therefore a closed $G_\delta$ in a compact Hausdorff space, so is a zero-set. Restrict a function defining that zero-set to Λ. $\blacksquare$
