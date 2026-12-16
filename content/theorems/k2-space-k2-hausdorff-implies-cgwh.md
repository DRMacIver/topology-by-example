---
name: 'Compactly generated $k_2$-Hausdorff spaces are CGWH'
kind: implication
hypotheses: [k2-space, k2-hausdorff]
conclusion: cgwh
status: lean
lean: TopologyByExample.CompactTests.two_k2h_cgwh
cross_ids:
  pi-base: [T000192]
---
## Statement

Every [compactly generated](../properties/k2-space.md) [$k_2$-Hausdorff](../properties/k2-hausdorff.md) space is [CGWH](../properties/cgwh.md).

## Proof

Let $f:K\to X$ be continuous with $K$ compact Hausdorff. To prove
$f(K)$ closed, take another such map $g:L\to X$. The set
$$
\{(y,x)\in L\times K : g(y)=f(x)\}
$$
is closed by the $k_2$-Hausdorff property applied to the two maps
on the compact Hausdorff product. Its projection onto $L$ is closed
by compactness of $K$ and equals $g^{-1}(f(K))$. Compact generation
therefore gives the claim. $\blacksquare$
