---
name: Proximal spaces are countably paracompact
kind: implication
hypotheses: [proximal]
conclusion: countably-paracompact
status: lean
lean: TopologyByExample.ProximalSpace.countablyParacompact
references:
  - {source: qagt-v32n2-p79-nyikos, locator: "Introduction, p. 79, reporting Bell's theorem"}
---
## Statement

Every proximal space is countably paracompact.

## Proof

Let $X$ be proximal. The unit interval $I$ is
[proximal by metrizability](pseudometrizable-implies-proximal.md),
so [$X\times I$ is proximal](product-proximal.md).
Both $X$ and $X\times I$ are therefore
[collectionwise normal](proximal-implies-collectionwise-normal.md),
hence [normal](collectionwise-normal-implies-normal.md).
[Dowker's characterization](dowker-product-characterization.md)
gives countable paracompactness of $X$. $\blacksquare$
