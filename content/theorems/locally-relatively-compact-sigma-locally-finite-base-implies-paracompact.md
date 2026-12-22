---
name: Locally relatively compact spaces with a σ-locally finite base are paracompact
kind: implication
hypotheses: [locally-relatively-compact, sigma-locally-finite-base]
conclusion: paracompact
status: lean
lean: TopologyByExample.paracompactSpace_of_locallyRelativelyCompactSpace_of_sigmaLocallyFiniteBase
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
is [paracompact](../properties/paracompact.md).

## Proof

Let $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ be a base with
each $\mathcal{B}_n$ locally finite. Keep only those basic open sets
$U_i \in \mathcal{B}_{r(i)}$ ($i \in I$) whose closures $\overline{U_i}$ are
compact; by local relative compactness these still cover $X$, and every compact
set meets only finitely many $U_i$ with $r(i) \le n$. Set
$W_n = \bigcup_{r(i) \le n} U_i$. Each compact closure $\overline{U_i}$ is
covered by $W_{b(i)}$ for some $b(i) \in \mathbb{N}$. For each $n$, the family
$\{U_i : \max(r(i), b(i)) < n\}$ is locally finite, so
$F_n = \bigcup_{\max(r(i), b(i)) < n} \overline{U_i}$ is closed. Given an open
cover $\mathcal{V}$ of $X$, cover each compact set $\overline{U_i}$ by finitely
many members $V_{i,1}, \dots, V_{i,m_i} \in \mathcal{V}$. The open sets
$(U_i \setminus F_{r(i)}) \cap V_{i,k}$ refine $\mathcal{V}$. Every $x \in X$
is covered by taking $i$ with $x \in U_i$ minimising $r(i)$ (for then
$x \notin F_{r(i)}$), and for any $x \in U_i$, the neighbourhood $U_i$ meets
$(U_j \setminus F_{r(j)}) \cap V_{j,k}$ only when $r(j) \le \max(r(i), b(i))$,
leaving only finitely many indices $(j, k)$. $\blacksquare$
