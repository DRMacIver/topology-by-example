---
name: Simply connected spaces have trivial first homology
kind: implication
hypotheses:
- simply-connected
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.simplyConnected_trivialFirstHomology
---
## Statement

Every [simply connected](../properties/simply-connected.md) space has [trivial first homology](../properties/trivial-first-homology.md).

## Proof

A simply connected space is path-connected and has trivial fundamental group. By the Hurewicz theorem in degree $1$, the first singular homology group $H_1(X; \mathbb{Z})$ is isomorphic to the abelianisation of $\pi_1(X, x_0)$, and is therefore trivial. $\blacksquare$
