---
name: 'Completely regular pseudocompact zero-set F-spaces with $G_\delta$ points are discrete'
kind: implication
hypotheses:
  - completely-regular
  - pseudocompact
  - gdelta-points
  - zero-set-f-space
conclusion: discrete
status: lean
lean: TopologyByExample.discrete_of_tychonoff_pseudocompact_gdeltaPoints_zeroSetFSpace
---
## Statement

Every [completely regular](../properties/completely-regular.md), [pseudocompact](../properties/pseudocompact.md) [F-space in the zero-set sense](../properties/zero-set-f-space.md) with [$G_\delta$ points](../properties/gdelta-points.md) is [discrete](../properties/discrete.md).

## Proof

Fix $x \in X$; we show that $\{x\}$ is open. Suppose towards a contradiction that $\{x\}$ is not open.

*Constructing a continuous function vanishing only at $x$.* Write $\{x\} = \bigcap_{n \in \mathbb{N}} U_n$ with each $U_n$ open. By complete regularity, for each $n$ choose a continuous function $g_n : X \to [0, 1]$ with $g_n(x) = 0$ and $g_n = 1$ on $X \setminus U_n$. Then $V_n = \{y \in X : g_n(y) \ne 0\}$ is a cozero set and $\bigcup_{n \in \mathbb{N}} V_n = X \setminus \{x\}$, so $X \setminus \{x\}$ is a cozero set and $\{x\}$ is a zero set. Squaring a continuous witness yields a continuous function $f : X \to \mathbb{R}$ with $f \ge 0$ everywhere and $f(y) = 0 \iff y = x$.

*Separating two sequences approaching $x$.* Because $\{x\}$ is not open, the open set $f^{-1}((-\infty, \varepsilon))$ cannot equal $\{x\}$ for any $\varepsilon > 0$, so for every $\varepsilon > 0$ there is $y \in X$ with $0 < f(y) < \varepsilon$. Recursively choose points $(y_n)_{n \in \mathbb{N}}$ with $r_n = f(y_n) > 0$, $r_0 < 1$, and $r_{n+1} < r_n / 4$ for all $n$. By induction $r_n < 4^{-n}$ and $(r_n)$ is strictly decreasing with $r_n < r_m / 4$ whenever $m < n$.

Set $I_n = (r_n / 2,\ 3 r_n / 2) \subseteq \mathbb{R}$. These open intervals are pairwise disjoint: if $m < n$, then $3 r_n / 2 < 3 r_m / 8 < r_m / 2$. Since each open interval in $\mathbb{R}$ is a cozero set, the countable unions
$$U = \bigcup_{k \in \mathbb{N}} f^{-1}(I_{2k}), \qquad V = \bigcup_{k \in \mathbb{N}} f^{-1}(I_{2k+1})$$
are disjoint cozero sets of $X$. Since $X$ is an F-space in the zero-set sense, there exist disjoint zero sets $A, B \subseteq X$ with $U \subseteq A$ and $V \subseteq B$.

*Contradiction with pseudocompactness.* Because $A$ and $B$ are disjoint, $x$ misses at least one of them; call that zero set $Z$ (so $Z = A$ if $x \notin A$, and $Z = B$ otherwise). In either case, $Z$ contains $y_{2k}$ for all $k$ (if $Z = A$) or $y_{2k+1}$ for all $k$ (if $Z = B$), so for every $\varepsilon > 0$ there exists $z \in Z$ with $f(z) < \varepsilon$.

Write $Z = g^{-1}(\{0\})$ for a continuous function $g : X \to \mathbb{R}$, and define $h(w) = f(w) + g(w)^2$. Then $h : X \to \mathbb{R}$ is continuous and strictly positive everywhere (for $h(w) = 0$ would force $f(w) = 0$ and $g(w) = 0$, giving $w = x \in Z$, impossible). By pseudocompactness, $1 / h$ is bounded above by some constant $C \ge 1$, so $h(w) \ge C^{-1}$ for all $w \in X$. Choosing $z \in Z$ with $f(z) < C^{-1}$ gives $h(z) = f(z) + 0 < C^{-1}$, a contradiction. $\blacksquare$
