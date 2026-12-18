---
name: Locally 1-Euclidean spaces are locally modelled on the half-line
kind: implication
hypotheses: [locally-one-euclidean]
conclusion: locally-half-line
status: lean
lean: TopologyByExample.TargetSpaceClosures.locallyHalfLine_of_locallyOneEuclidean
---
## Statement

Every [locally $1$-Euclidean](../properties/locally-one-euclidean.md) space is [locally homeomorphic to the half-line $[0, \infty)$](../properties/locally-half-line.md).

## Proof

The exponential map $t \mapsto e^t$ is a homeomorphism from $\mathbb{R}$ onto the open subspace $(0, \infty) \subseteq [0, \infty)$, hence an open embedding $\mathbb{R} \hookrightarrow [0, \infty)$. Composing any local chart into $\mathbb{R}$ with this open embedding gives a local chart into $[0, \infty)$ defined on the same open neighbourhood. $\blacksquare$
