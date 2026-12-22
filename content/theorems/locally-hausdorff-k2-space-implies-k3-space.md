---
name: 'Locally Hausdorff $k_2$-spaces are $k_3$-spaces'
kind: implication
hypotheses: [locally-hausdorff, k2-space]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.locallyHausdorff_two_three
cross_ids:
  pi-base: [T000436]
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) [$k_2$-space](../properties/k2-space.md) is a [$k_3$-space](../properties/k3-space.md).

## Proof

Suppose $A$ has closed trace on each compact Hausdorff subspace of $X$.
Take a continuous map $f:K\to X$ with $K$ compact Hausdorff. At each
$y\in K$, pull back a Hausdorff neighbourhood of $f(y)$ and take a compact
neighbourhood $L$ of $y$ inside this preimage. Then $f(L)$ is compact
Hausdorff, so $A\cap f(L)$ is closed in $f(L)$. Hence $f^{-1}(A)$ is
relatively closed on a neighbourhood of every point and therefore closed
in $K$. The $k_2$ property gives closedness of $A$. $\blacksquare$
