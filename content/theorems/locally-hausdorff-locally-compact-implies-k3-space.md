---
name: 'Locally Hausdorff locally compact spaces are $k_3$-spaces'
kind: implication
hypotheses: [locally-hausdorff, locally-compact]
conclusion: k3-space
status: lean
lean: TopologyByExample.CompactTests.locallyHausdorff_three
cross_ids:
  pi-base: [T000435]
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) [locally compact](../properties/locally-compact.md) space is a [$k_3$-space](../properties/k3-space.md).

## Proof

Suppose $A$ has closed trace on each compact Hausdorff subspace.
At each $x$ outside $A$, choose a Hausdorff neighbourhood and inside it
a compact neighbourhood $K$ of $x$. Then $K$ is Hausdorff and
$K\setminus A$ is relatively open in $K$. This gives a neighbourhood
of $x$ missing $A$, proving closedness. $\blacksquare$
