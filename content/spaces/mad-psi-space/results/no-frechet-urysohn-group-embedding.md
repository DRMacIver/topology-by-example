---
name: No embedding in a Fréchet–Urysohn group
status: lean
lean: TopologyByExample.MADPsiSpace.not_isEmbedding_frechetUrysohnGroup
---
## Statement

The MAD Ψ-space is not homeomorphic to a subspace of any Hausdorff topological group that is
Fréchet–Urysohn.

## Proof

Suppose $e$ is an embedding of the space in a Hausdorff topological group $G$ that is
[Fréchet–Urysohn](../../../properties/frechet-urysohn.md): every point in the closure of a set is
the limit of a sequence in the set. Write $P_A = e(p_A)$ and $N_n = e(n)$.

*A nontrivial sequence converges to $1$.* Fix $A \in \mathcal{A}$. As $n \to \infty$ in $A$, the
points $n$ converge to $p_A$, so $P_A^{-1} N_n \to 1$, and $P_A^{-1} N_n \ne 1$ because $e$ is
injective. So $1$ lies in the closure of $G \setminus \{1\}$, and there is a sequence $t_i \ne 1$
with $t_i \to 1$.

*Translated tails.* The family $\mathcal{A}$ is infinite; choose distinct $A_0, A_1, \ldots$ in
it, and let
$$
S_i = \{t_i P_{A_i}^{-1} N_n : n \in A_i\} \setminus \{1\}.
$$
As $n \to \infty$ in $A_i$, $t_i P_{A_i}^{-1} N_n \to t_i \ne 1$, so $t_i$ lies in the closure
of $S_i$. On the other hand $1$ does not. Let $K = \{p_{A_i}\} \cup A_i$, which is compact (every
neighbourhood of $p_{A_i}$ contains all but finitely many points of $A_i$), so $e(K)$ is compact
and hence closed in $G$. Put $q = P_{A_i} t_i^{-1}$. Left multiplication by $q$ sends
$t_i P_{A_i}^{-1} N_n$ to $N_n$, so it maps $S_i$ into $e(K) \setminus \{q\}$. If $1$ were in the
closure of $S_i$, then $q$ would be in the closure of $e(K) \setminus \{q\}$, hence in $e(K)$.
But $q \ne P_{A_i}$ since $t_i \ne 1$, so $q = N_m$ for some $m \in A_i$; and $N_m$ is isolated
in $e(K)$, since $e$ is an embedding and $m$ is isolated, so it is not in the closure of
$e(K) \setminus \{N_m\}$.

*A diagonal sequence.* Since $t_i \to 1$ and each $t_i$ lies in the closure of $S_i$, the
point $1$ lies in the closure of $\bigcup_i S_i$. So some sequence $g_j \in S_{i_j}$, say
$g_j = t_{i_j} P_{A_{i_j}}^{-1} N_{n_j}$ with $n_j \in A_{i_j}$, converges to $1$. For each
fixed $m$, the point $1$ has a neighbourhood disjoint from $S_m$, so $i_j \ne m$ for all large
$j$; hence $i_j \to \infty$. Then $t_{i_j} \to 1$, and so
$h_j = P_{A_{i_j}}^{-1} N_{n_j} = t_{i_j}^{-1} g_j \to 1$.

*A cluster point.* The sequence $(n_j)$ has a cluster point $x$ in the space. If some $m$ equals
$n_j$ for infinitely many $j$, take $x = m$. Otherwise $(n_j)$ eventually leaves every finite
set, its range is infinite, and by maximality of $\mathcal{A}$ the range meets some
$A \in \mathcal{A}$ in an infinite set; then $n_j \in A$ for infinitely many $j$, and $p_A$ is a
cluster point. Choose an ultrafilter $\mathcal{U}$ on $\mathbb{N}$ containing the cofinite sets
along which $n_j \to x$. Then $N_{n_j} \to e(x)$ along $\mathcal{U}$, so
$P_{A_{i_j}} = N_{n_j} h_j^{-1} \to e(x)$ along $\mathcal{U}$, and, $e$ being an embedding,
$p_{A_{i_j}} \to x$ along $\mathcal{U}$.

*The contradiction.* The point $x$ is not some $m \in \mathbb{N}$, since $\{m\}$ is a
neighbourhood of $m$ containing no added point. So $x = p_A$ for some $A$, and the neighbourhood
$\{p_A\} \cup A$ contains no other added point; hence $A_{i_j} = A$ for $\mathcal{U}$-almost all
$j$. But the $A_i$ are distinct and $i_j \to \infty$, so $A_{i_j} \ne A$ for all large $j$,
and $\mathcal{U}$ contains the cofinite sets. $\blacksquare$
