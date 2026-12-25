---
name: Locally finite paracompact pseudocompact spaces are countable
kind: implication
hypotheses:
  - locally-finite
  - paracompact
  - pseudocompact
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_locallyFinite_of_paracompact_of_pseudocompact
---
## Statement

Every [locally finite](../properties/locally-finite.md), [paracompact](../properties/paracompact.md), [pseudocompact](../properties/pseudocompact.md) space is [countable](../properties/countable.md).

## Proof

Let $X$ be such a space. By local finiteness, every point $x \in X$ has an open finite neighbourhood $U_x$. By paracompactness, the open cover $\{U_x : x \in X\}$ admits a locally finite open refinement $\mathcal{V}$. Every set $V \in \mathcal{V}$ is finite (being contained in some $U_x$), and by local finiteness of $\mathcal{V}$ every point $x \in X$ belongs to only finitely many members of $\mathcal{V}$.

Define a symmetric relation $x \sim_1 y$ if some $V \in \mathcal{V}$ contains both $x$ and $y$, and let $\sim$ be its reflexive-transitive closure. For every $x \in X$, the set $\{y : x \sim_1 y\}$ is a finite union of finite sets, hence finite. By induction on the path length $n$, the set of points reachable from $x$ in exactly $n$ steps is finite, so every equivalence class $C(x)$ is countable.

Each equivalence class $C(x)$ is open: if $y \in C(x)$, pick $V \in \mathcal{V}$ containing $y$; then every $z \in V$ satisfies $y \sim_1 z$ and hence $z \in C(x)$.

We claim that there are only finitely many equivalence classes. Suppose for a contradiction that the set of equivalence classes is infinite, and pick a sequence of distinct equivalence classes $(C_n)_{n \in \mathbb{N}}$. Define $f : X \to \mathbb{R}$ by setting $f(x) = n$ if $C(x) = C_n$ and $f(x) = 0$ otherwise. Because $f$ is constant on each open equivalence class, $f$ is continuous. Yet $f$ takes every natural number value $n$, contradicting pseudocompactness of $X$.

Therefore $X$ is a finite union of countable equivalence classes, and hence is countable. $\blacksquare$
