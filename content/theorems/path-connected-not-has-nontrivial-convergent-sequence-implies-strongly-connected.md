---
name: Path-connected spaces without nontrivial convergent sequences are strongly connected
kind: implication
hypotheses: [path-connected, ~has-nontrivial-convergent-sequence]
conclusion: strongly-connected
status: lean
lean: TopologyByExample.stronglyConnectedSpace_of_pathPreconnected_of_no_injective_sequence
---
## Statement

Every [path-connected](../properties/path-connected.md) space with
[no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md)
is [strongly connected](../properties/strongly-connected.md).

## Proof

Let $f : X \to \mathbb{R}$ be continuous and let $x, y \in X$. Choose a path
$p : I \to X$ from $x$ to $y$. The image $p(I)$ must be finite: if it were
infinite, choosing $t_n \in I$ with pairwise distinct values $p(t_n)$ and
passing to a convergent subsequence $t_{n_k} \to t$ in $I$ would give an
injective convergent sequence $p(t_{n_k}) \to p(t)$ in $X$. Hence $f(p(I))$ is
both finite and connected in $\mathbb{R}$, so it is a singleton and
$f(x) = f(y)$. Therefore every continuous real-valued function on $X$ is
constant. $\blacksquare$
