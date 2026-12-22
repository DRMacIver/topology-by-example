---
name: 'Locally Hausdorff $k_2$-spaces are $k_3$-spaces'
kind: implication
hypotheses: [k2-space, locally-hausdorff]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.three_of_locallyHausdorff
---
## Statement

Locally Hausdorff $k_2$-spaces are $k_3$-spaces.

## Proof

Let $X$ be [locally Hausdorff](../properties/locally-hausdorff.md) and
[compactly generated](../properties/k2-space.md), and suppose $A\subseteq X$
has closed trace on each compact Hausdorff subspace. It suffices to show
that $f^{-1}(A)$ is closed for every continuous map $f:K\to X$ from a
compact Hausdorff space.

For $x\in K$ choose a Hausdorff neighbourhood $U$ of $f(x)$. The set
$f^{-1}(U)$ contains a compact neighbourhood $C$ of $x$ by regularity
of $K$. Now $f(C)$ is a compact subspace of $U$, hence Hausdorff. Thus
$A\cap f(C)$ is closed in $f(C)$, and $f^{-1}(A)\cap C$ is closed in $C$.
Every point outside $f^{-1}(A)$ consequently has a neighbourhood
disjoint from it. $\blacksquare$
