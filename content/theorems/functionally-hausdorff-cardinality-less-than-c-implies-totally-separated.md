---
name: Functionally Hausdorff spaces of cardinality less than the continuum are totally separated
kind: implication
hypotheses: [functionally-hausdorff, cardinality-less-than-c]
conclusion: totally-separated
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_mk_lt_continuum
---
## Statement

Every [functionally Hausdorff](../properties/functionally-hausdorff.md) space of [cardinality less than the continuum](../properties/cardinality-less-than-c.md) is [totally separated](../properties/totally-separated.md).

## Proof

Let $x \ne y$ in $X$, and choose a continuous $f : X \to [0, 1]$ with $f(x) = 0$ and $f(y) = 1$. The image of $f$ has fewer than $\mathfrak{c}$ points, so some $t \in (0, 1)$ is not a value of $f$. Then $f^{-1}([0, t)) = f^{-1}([0, t])$ is clopen, contains $x$ and misses $y$. $\blacksquare$
