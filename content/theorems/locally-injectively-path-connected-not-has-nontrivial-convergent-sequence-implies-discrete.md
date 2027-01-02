---
name: "Locally injectively path connected, not Has a nontrivial convergent sequence implies Discrete"
kind: implication
hypotheses: [locally-injectively-path-connected, ~has-nontrivial-convergent-sequence]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnected_of_no_injective_sequence
---
## Statement

Every [locally injectively path connected](../properties/locally-injectively-path-connected.md) space with no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) is [discrete](../properties/discrete.md).

## Proof

Let $x$ be a point of such a space $X$, and let $V$ be an open injectively path connected set
containing $x$. An injective sequence converging in the subspace $V$ converges in $X$, so $V$
has no nontrivial convergent sequence. An
[injectively path connected space with no nontrivial convergent sequence has at most one point](injectively-path-connected-no-nontrivial-convergent-sequence-implies-subsingleton.md),
so $V = \{x\}$. So every one-point subset of $X$ is open. $\blacksquare$
