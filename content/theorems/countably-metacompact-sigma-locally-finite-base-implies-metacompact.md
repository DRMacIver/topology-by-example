---
name: Countably metacompact spaces with a σ-locally finite base are metacompact
kind: implication
hypotheses: [countably-metacompact, sigma-locally-finite-base]
conclusion: metacompact
status: lean
lean: TopologyByExample.metacompactSpace_of_countablyMetacompactSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md) space with
a [σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[metacompact](../properties/metacompact.md).

## Proof

Let $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ be a base with
each $\mathcal{B}_n$ locally finite, and let $\mathcal{U}$ be an open cover of
$X$. For each $n$, let $W_n$ be the union of all $B \in \mathcal{B}_n$
contained in some member of $\mathcal{U}$. Because $\mathcal{B}$ is a base,
$\{W_n : n \in \mathbb{N}\}$ is a countable open cover of $X$. By countable
metacompactness, it has a point-finite open refinement $\{V_n : n \in \mathbb{N}\}$
with $V_n \subseteq W_n$. The family
$\{V_n \cap B : n \in \mathbb{N},\; B \in \mathcal{B}_n,\; \exists U \in \mathcal{U},\; B \subseteq U\}$
is an open refinement of $\mathcal{U}$: every $x \in X$ lies in some $V_n$,
hence in $W_n$, hence in some $B \in \mathcal{B}_n$ refined into $\mathcal{U}$;
and each $x \in X$ belongs to only finitely many $V_n$, and for each such $n$
to only finitely many $B \in \mathcal{B}_n$ by local finiteness. $\blacksquare$
