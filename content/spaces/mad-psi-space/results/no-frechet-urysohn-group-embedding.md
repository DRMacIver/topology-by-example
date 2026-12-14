---
name: No embedding in a Fréchet–Urysohn group
status: lean
lean: TopologyByExample.MADPsiSpace.not_isEmbedding_frechetUrysohnGroup
---
## Statement

The MAD Ψ-space is not homeomorphic to a subspace of any Hausdorff topological group that is
Fréchet–Urysohn.

## Proof

Suppose $e$ embeds the space in such a group $G$. Since $G$ is not discrete, some sequence
$t_i \ne 1$ converges to $1$. Choose distinct members $A_i$ of $\mathcal{A}$ and let $S_i$ be
the set of elements $t_i\, e(p_{A_i})^{-1} e(n) \ne 1$ with $n \in A_i$. Then $t_i$ lies in the
closure of $S_i$, while $1$ does not, because the image of the compact neighbourhood
$\{p_{A_i}\} \cup A_i$ is closed. Hence $1$ is a limit of a sequence
$t_{i_j}\, e(p_{A_{i_j}})^{-1} e(n_j)$ with $i_j \to \infty$, so
$e(p_{A_{i_j}})^{-1} e(n_j) \to 1$. By maximality of $\mathcal{A}$ the points $n_j$ have a
cluster point $x$, and along an ultrafilter witnessing it the added points $p_{A_{i_j}}$ also
converge to $x$. This is impossible, since the added points form a closed discrete set and the
$A_{i_j}$ are eventually distinct from any given member. $\blacksquare$
