---
name: Tychonoff Lindelöf spaces are realcompact
kind: implication
hypotheses: [completely-regular, t0, lindelof]
conclusion: realcompact
status: lean
lean: TopologyByExample.realcompactSpace_of_lindelofSpace
references:
  - {source: engelking, locator: "Theorem 3.11.12"}
---
## Statement

Every [completely regular](../properties/completely-regular.md) [T₀](../properties/t0.md)
[Lindelöf](../properties/lindelof.md) space is [realcompact](../properties/realcompact.md).

## Proof

Let $X$ be a completely regular T₀ Lindelöf space. By the
[ultrafilter criterion for realcompactness](realcompact-evaluation-criterion.md),
it suffices to show that every ultrafilter $\mathcal{F}$ on $X$ whose image
under every continuous real-valued function converges in $\mathbb{R}$ converges
to some point of $X$.

Suppose for a contradiction that $\mathcal{F}$ converges to no point of $X$. For
each $x \in X$, choose an open neighbourhood $U_x$ of $x$ with
$U_x \notin \mathcal{F}$, so $X \setminus U_x \in \mathcal{F}$. By complete
regularity, choose a continuous function $g_x : X \to [0, 1]$ with $g_x(x) = 1$
and $g_x = 0$ on $X \setminus U_x$. The open sets $V_x = \{y \in X : g_x(y) > 0\}$
cover $X$. Since $X$ is Lindelöf and nonempty (as $\mathcal{F}$ exists), a
countable subfamily $(V_{x_n})_{n \in \mathbb{N}}$ covers $X$.

Define $G(y) = \sum_{n=0}^{\infty} 2^{-n} g_{x_n}(y)$. The series converges
uniformly, so $G : X \to \mathbb{R}$ is continuous, and $G(y) > 0$ for every
$y \in X$ because $(V_{x_n})$ covers $X$. Hence $1/G : X \to \mathbb{R}$ is
continuous. On the other hand, for every $N \in \mathbb{N}$, the set
$\bigcap_{k < N} (X \setminus U_{x_k})$ belongs to $\mathcal{F}$, and on this
set $0 < G(y) \le 2 \cdot 2^{-N}$. Thus $G$ tends to $0$ along $\mathcal{F}$
through positive values, so $1/G$ tends to $+\infty$ along $\mathcal{F}$,
contradicting the assumption that $1/G$ converges to a real number along
$\mathcal{F}$. $\blacksquare$
