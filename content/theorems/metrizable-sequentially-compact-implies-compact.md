---
name: Sequentially compact metrizable spaces are compact
kind: implication
hypotheses: [metrizable, sequentially-compact]
conclusion: compact
status: lean
lean: compactSpace_iff_seqCompactSpace
lean_proof: "letI := TopologicalSpace.pseudoMetrizableSpaceUniformity X; haveI := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X; compactSpace_iff_seqCompactSpace.mpr inferInstance"
cross_ids:
  pi-base: [T000003, T000407, T000520, T000738]
---
## Statement

Every [sequentially compact](../properties/sequentially-compact.md) metrizable
space is compact.

## Proof

Let $d$ be a metric inducing the topology of a sequentially compact space $X$,
and let $\mathcal{U}$ be an open cover of $X$. We find a finite subfamily of
$\mathcal{U}$ that covers $X$.

*Claim 1: there is $r > 0$ such that every ball $B(x, r)$ lies in a member of
$\mathcal{U}$.* Suppose not. Then for each $n \ge 1$ there is $x_n$ such that
$B(x_n, 1/n)$ lies in no member of $\mathcal{U}$. A subsequence $x_{n_k}$
converges to some $y$. Choose $U \in \mathcal{U}$ containing $y$ and
$\varepsilon > 0$ with $B(y, \varepsilon) \subseteq U$. For large $k$ we have
$d(x_{n_k}, y) < \varepsilon / 2$ and $1/n_k < \varepsilon/2$, so the triangle
inequality gives $B(x_{n_k}, 1/n_k) \subseteq B(y, \varepsilon) \subseteq U$,
a contradiction.

*Claim 2: finitely many balls of radius $r$ cover $X$.* Suppose not. Then we may
choose $y_0, y_1, \dots$ inductively with $y_k$ outside
$B(y_0, r) \cup \dots \cup B(y_{k-1}, r)$. Then $d(y_j, y_k) \ge r$ for
$j \ne k$, so no subsequence of $(y_k)$ is Cauchy, and hence none converges. This
contradicts sequential compactness.

By Claim 2, finitely many balls of radius $r$ cover $X$. By Claim 1, each lies in
a member of $\mathcal{U}$, and these finitely many members cover $X$.
$\blacksquare$
