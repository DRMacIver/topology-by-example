---
name: Countably paracompact spaces with a σ-locally finite base are paracompact
kind: implication
hypotheses: [countably-paracompact, sigma-locally-finite-base]
conclusion: paracompact
status: lean
lean: TopologyByExample.ParacompactSigmaLocallyFinite.paracompactSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md) space with
a [σ-locally finite base](../properties/sigma-locally-finite-base.md) is
[paracompact](../properties/paracompact.md).

## Proof

Let $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ be a base with
each $\mathcal{B}_n$ locally finite, and let $\mathcal{U}$ be an open cover of
$X$. For each $n$, let $W_n$ be the union of all $B \in \mathcal{B}_n$
contained in some member of $\mathcal{U}$. Then $\{W_n : n \in \mathbb{N}\}$ is
a countable open cover of $X$. By countable paracompactness, it has a locally
finite open refinement $\{V_n : n \in \mathbb{N}\}$ with $V_n \subseteq W_n$.
The family
$\{V_n \cap B : n \in \mathbb{N},\; B \in \mathcal{B}_n,\; \exists U \in \mathcal{U},\; B \subseteq U\}$
is an open cover refining $\mathcal{U}$. For any $x \in X$, choose a
neighbourhood $G$ meeting only finitely many $V_n$, and for each such $n$
choose a neighbourhood $H_n$ meeting only finitely many $B \in \mathcal{B}_n$;
then $G \cap \bigcap H_n$ meets only finitely many sets in the refinement, so
the refinement is locally finite. $\blacksquare$
