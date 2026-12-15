---
name: Every arc-connected space with no nontrivial convergent sequence is a subsingleton
kind: implication
hypotheses: [arc-connected, ~has-nontrivial-convergent-sequence]
conclusion: subsingleton
status: lean
lean: TopologyByExample.injectivelyPathConnected_not_hasNontrivialConvergentSequence_subsingleton
---
## Statement

Every [arc-connected](../properties/arc-connected.md) space with no [nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md) has at most one point.

## Proof

If a space $X$ contains two distinct points $x$ and $y$, arc-connectedness yields an injective continuous map $p : [0, 1] \to X$. Composing $p$ with the injective sequence $n \mapsto \frac{1}{n+1}$ converging to $0$ in $[0, 1]$ gives an injective sequence in $X$ converging to $p(0)$, a contradiction. $\blacksquare$
