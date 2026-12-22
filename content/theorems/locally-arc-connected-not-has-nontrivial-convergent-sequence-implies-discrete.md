---
name: Locally arc-connected spaces without nontrivial convergent sequences are discrete
kind: implication
hypotheses: [locally-arc-connected, ~has-nontrivial-convergent-sequence]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_locallyArcConnected_of_no_injective_sequence
---
## Statement

Every [locally arc-connected](../properties/locally-arc-connected.md) space with
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [discrete](../properties/discrete.md).

## Proof

Let $x \in X$. Because $X$ is locally arc connected, there is an open
arc-connected neighbourhood $V$ of $x$. As a subspace of $X$, $V$ has no
injective convergent sequence. Any injective path $p : I \to V$ between
distinct points would yield an injective convergent sequence
$p(1/(n+1)) \to p(0)$, so $V$ cannot contain any point other than $x$. Thus
$\{x\} = V$ is open for every $x \in X$, and $X$ is discrete. $\blacksquare$
