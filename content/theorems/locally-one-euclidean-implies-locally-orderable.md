---
name: Locally 1-Euclidean spaces are locally orderable
kind: implication
hypotheses: [locally-one-euclidean]
conclusion: locally-orderable
status: lean
lean: TopologyByExample.TargetSpaceClosures.locallyOrderable_of_locallyOneEuclidean
---
## Statement

Every [locally $1$-Euclidean](../properties/locally-one-euclidean.md) space is [locally orderable](../properties/locally-orderable.md).

## Proof

For any point $x \in X$, take a local homeomorphism $\varphi$ from an open neighbourhood $U$ of $x$ onto an open subset of $\mathbb{R}$, and choose an open interval $(a, b) \subseteq \varphi(U)$ containing $\varphi(x)$. Then $V = \varphi^{-1}((a, b))$ is an open neighbourhood of $x$ homeomorphic to $(a, b)$, whose subspace topology coincides with its order topology. Pulling the linear order on $(a, b)$ back along $\varphi|_V$ equips $V$ with a linear order inducing its subspace topology. $\blacksquare$
