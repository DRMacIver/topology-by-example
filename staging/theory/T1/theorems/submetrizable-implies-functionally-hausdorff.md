---
name: Submetrizable spaces are functionally Hausdorff
kind: implication
hypotheses: [submetrizable]
conclusion: functionally-hausdorff
status: lean
lean: TopologyByExample.SubmetrizableSpace.functionallyHausdorffSpace
cross_ids:
  pi-base: [T000408]
---
## Statement

Every [submetrizable](../properties/submetrizable.md) space is
[functionally Hausdorff](../properties/functionally-hausdorff.md).

## Proof

Let $X$ be submetrizable, and let $d$ be a metric on the set $X$ whose topology is coarser than
that of $X$. Let $x \ne y$ be points of $X$, and put $f(z) = \min(d(z, x) / d(x, y), 1)$. Then
$|d(z, x) - d(w, x)| \le d(z, w)$ by the triangle inequality, so $f$ is a continuous map from
$X$ to $[0, 1]$ for the topology of $d$, and hence for the finer topology of $X$. It takes the
value $0$ at $x$ and $1$ at $y$. $\blacksquare$
