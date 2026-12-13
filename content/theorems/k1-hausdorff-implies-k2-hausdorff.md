---
name: '$k_1$-Hausdorff spaces are $k_2$-Hausdorff'
kind: implication
hypotheses: [k1-hausdorff]
conclusion: k2-hausdorff
status: lean
lean: TopologyByExample.CompactTests.k1h_k2h
---
## Statement

$k_1$-Hausdorff spaces are $k_2$-Hausdorff.

## Proof

For two continuous maps $f,g:K\to X$ from a compact Hausdorff space,
the union $f(K)\cup g(K)$ is compact, hence Hausdorff. Where the maps
differ, take disjoint neighbourhoods of their values in this union.
The intersection of their preimages is a neighbourhood disjoint from
the coincidence set. $\blacksquare$
