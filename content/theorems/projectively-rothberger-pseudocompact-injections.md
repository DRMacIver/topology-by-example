---
name: Pseudocompact subspaces of projectively Rothberger spaces
kind: general
concerns: {properties: [projectively-rothberger, functionally-hausdorff, pseudocompact, scattered]}
status: lean
lean: TopologyByExample.ProjectivelyRothberger.scattered_of_injective
---
## Statement

Suppose $X$ is [functionally Hausdorff](../properties/functionally-hausdorff.md) and [projectively Rothberger](../properties/projectively-rothberger.md). If a [pseudocompact](../properties/pseudocompact.md) space $Y$
admits a continuous injection $p:Y\to X$, then $Y$ is [scattered](../properties/scattered.md).
In particular every pseudocompact subspace of $X$ is scattered.

## Proof

Take the evaluation map
$$
e:X\longrightarrow [0,1]^{C(X,[0,1])},\qquad e(x)(f)=f(x).
$$
It is continuous in every coordinate and injective by functional
Hausdorffness. The cube is compact Hausdorff, so the closure of
$e[p[Y]]$ is [scattered](projectively-rothberger-pseudocompact-scattered-closure.md).
Given any nonempty subset of $Y$, its image under $e\circ p$ has
an isolated point. Pull an isolating neighbourhood back to $Y$.
Injectivity makes the corresponding point isolated in the given subset. $\blacksquare$
