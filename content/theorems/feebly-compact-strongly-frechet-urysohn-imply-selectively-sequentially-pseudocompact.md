---
name: Convergent selections in feebly compact strongly Fréchet–Urysohn spaces
kind: implication
hypotheses: [feebly-compact, strongly-frechet-urysohn]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.FeeblyCompactSpace.selectivelySequentially
---
## Statement

Every [feebly compact](../properties/feebly-compact.md)
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md)
space is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Given nonempty open sets $U_n$, choose a point $x$ each of whose
neighbourhoods meets infinitely many terms. Then $x$ is in the closure
of every set $A_n=\bigcup_{k\ge n}U_k$. The sets $A_n$ decrease, so
there are points $y_n\in A_n$ with $y_n\to x$.

For each $n$ choose $k_n\ge n$ with $y_n\in U_{k_n}$. Since $k_n$
tends to infinity, pass to a subsequence on which $k_n$ is strictly
increasing. Use $y_n$ as the selection from $U_{k_n}$ along that
subsequence and make arbitrary choices at the remaining indices.
The selected points have a subsequence converging to $x$.
$\blacksquare$
