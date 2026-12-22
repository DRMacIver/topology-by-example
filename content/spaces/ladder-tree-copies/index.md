---
name: Copies of a compact tree converging along the ladder tree
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: inferInstance}
  - {condition: nontrivial, status: lean, lean: "⟨⟨.limit, .pt OnePoint.infty 0, nofun⟩⟩"}
lean:
  type: TopologyByExample.LadderTreeCopies.Space
  module: TopologyByExample.Spaces.LadderTreeCopies
forms:
  subject: the space of copies of a compact tree converging along the ladder tree
---
## Definition

*The tree.* Let $Y$ consist of the following points.

- All finite sequences $t$ of countable ordinals, called *nodes*.
- A point $s(t,\lambda)$ for each node $t$ and each countable ordinal $\lambda$, called a *stop* over $t$.
- All infinite sequences $c=(c_0,c_1,\dots)$ of countable ordinals.

For a node $t$ let $[t]$ be the set of all nodes and infinite sequences with initial segment $t$, together with all stops
over nodes with initial segment $t$. Write $t\alpha$ for the extension of $t$ by the term $\alpha$. For countable
ordinals $\beta<\lambda$ put
$$
\begin{aligned}
V(t,\beta)&=\{t\}\cup\{s(t,\mu):\mu>\beta\}\cup\bigcup_{\alpha>\beta}[t\alpha],\\
V(t,\beta,\lambda)&=\{s(t,\mu):\beta<\mu\le\lambda\}\cup\bigcup_{\beta<\alpha<\lambda}[t\alpha].
\end{aligned}
$$
A set $U\subseteq Y$ is open if every node $t\in U$ satisfies $V(t,\beta)\subseteq U$ for some $\beta$, and every stop
$s(t,\lambda)\in U$ with $\lambda>0$ satisfies $V(t,\beta,\lambda)\subseteq U$ for some $\beta<\lambda$. These sets are
closed under finite intersections and arbitrary unions, since the sets $V(t,\beta)$ and $V(t,\beta,\lambda)$ decrease when
$\beta$ increases. The infinite sequences are isolated. So are the stops $s(t,\lambda)$ with $\lambda=0$ or $\lambda$ a
successor, since $V(t,\beta,\beta+1)=\{s(t,\beta+1)\}$.

*The compact space.* Let $K=Y\cup\{\infty\}$ be the
[one-point compactification](../../operators/one-point-compactification.md) of $Y$. The neighbourhoods of $\infty$ are the
sets containing $\infty$ whose complement lies in a closed compact subset of $Y$.

*The ladder tree.* Let $Z$ be the [ladder tree with countable exceptional sets](../countable-ladder-tree/index.md). Its
points are the nodes and some of the infinite sequences, so $Z\subseteq Y\subseteq K$. The topology of $Z$ is the
subspace topology. Indeed, if $U\subseteq Y$ is open and $t\in U$ is a node, then $[t\alpha]\subseteq U$ for all but
countably many $\alpha$, so $U\cap Z$ is open in $Z$. Conversely let $W$ be open in $Z$. For each node $t\in W$ choose
$\beta_t$ with $[t\alpha]\cap Z\subseteq W$ for all $\alpha>\beta_t$. The union of the sets $V(t,\beta_t)$ and of the
singletons of the infinite sequences in $W$ is open in $Y$ and has trace $W$ on $Z$.

*The space.* Let $X=(K\times\mathbb N)\cup\{p\}$. A set $U\subseteq X$ is open if

- for each $n$ the set $U_n=\{x\in K:(x,n)\in U\}$ is open in $K$, and
- in case $p\in U$, for each $z\in Z$ there are a neighbourhood $N$ of $z$ in $K$ and an $m\in\mathbb N$ such that
  $N\subseteq U_n$ for all $n\ge m$.

These sets are closed under finite intersections and arbitrary unions. Each copy $K\times\{n\}$ is open and closed in $X$
and homeomorphic to $K$. For each $z\in Z$ the points $(z,n)$ converge to $p$.

## Description

The space is [σ-compact](sigma-compact.md) and [$k$-Rothberger](k-rothberger.md), but the second player has
[no winning strategy](strategically-k-menger.md) in the $k$-Menger game. The second player does
have a winning strategy in the Menger game: in the $n$th round she covers $\{p\}\cup(K\times\{0,\dots,n\})$. So the games
for open covers and for $k$-covers differ here.

Compact subsets of $X$ [are closed](kc-space.md), but $X$ is [not Hausdorff](t2.md). It is
[compactly generated](k2-space.md), [semiregular](semiregular.md) and [strongly Choquet](strongly-choquet.md). The point
$p$ [has no compact neighbourhood](locally-compact.md).
