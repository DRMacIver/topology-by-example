---
name: Completely metrizable locally connected spaces are locally path connected
kind: implication
hypotheses: [completely-metrizable, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
references:
  - {source: fremlin-1992-finite-length, locator: 'Lemma 3A, p. 454'}
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md),
[locally connected](../properties/locally-connected.md) space is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be a completely metrizable locally connected space, and choose a compatible complete metric $d$ on $X$. If $X$ is empty, the conclusion holds vacuously. Otherwise fix a point $o \in X$, and let $C_b(X)$ be the Banach space of bounded continuous real-valued functions on $X$ with the supremum norm $\|\cdot\|_\infty$. For each $x \in X$, define $\Phi(x) \in C_b(X)$ by $\Phi(x)(z) = d(x, z) - d(o, z)$. By the triangle inequality, $|\Phi(x)(z)| \le d(x, o)$ for all $z \in X$, and $|\Phi(x)(z) - \Phi(y)(z)| = |d(x, z) - d(y, z)| \le d(x, y)$ with equality at $z = y$, so $\Phi : X \to C_b(X)$ is an isometric embedding. Because $X$ is complete, $\Phi(X)$ is closed in $C_b(X)$.

*Chains in connected open sets.* Let $V \subseteq X$ be a connected open set, let $x, y \in V$, and let $\varepsilon > 0$. Because $X$ is locally connected, every point of $V$ has a connected open neighbourhood contained in $V$ of diameter at most $\varepsilon$. Call a finite sequence $W_0, \dots, W_k$ of such neighbourhoods a *chain* from $x$ to $z$ if $x \in W_0$, $z \in W_k$, and $W_i \cap W_{i+1} \ne \emptyset$ for $0 \le i < k$. The set of points of $V$ reachable from $x$ by a chain is open in $V$, and its complement in $V$ is also open in $V$ (if $z$ is not reachable, no point of a small connected neighbourhood of $z$ in $V$ is reachable). Because $V$ is connected and $x$ is reachable, $y$ is reachable from $x$ by a chain.

*Polygonal approximation.* We show that any two points $x, y$ in a connected open set $V \subseteq X$ are joined by a path in $\overline{V}$. Using chains, construct inductively a sequence of piecewise-linear paths $\gamma_n : I \to C_b(X)$ from $\Phi(x)$ to $\Phi(y)$ such that at stage $n$ the interval $I$ is partitioned into finitely many subintervals, on each subinterval $\gamma_n$ is the straight line segment between $\Phi(a)$ and $\Phi(b)$ for two vertices $a, b \in V$, and $a, b$ lie in a connected open subset $W \subseteq V$ of diameter at most $2^{-n}$. For stage $0$, pick a chain inside $V$ from $x$ to $y$ of sets of diameter at most $1$, choose one point in each consecutive overlap as the intermediate vertices, and join their images under $\Phi$ linearly. To pass from stage $n$ to stage $n + 1$, replace each segment between $\Phi(a)$ and $\Phi(b)$ on its parameter subinterval $J$ by a polygonal path built from a chain inside its label $W$ with sets of diameter at most $2^{-(n+1)}$, subdivided over the same subinterval $J$.

On each stage-$n$ subinterval $J$ with label $W$ and initial vertex $a \in W$, every vertex of both $\gamma_n|_J$ and $\gamma_{n+1}|_J$ lies in $\Phi(W)$, hence in the closed ball in $C_b(X)$ of radius $2^{-n}$ centred at $\Phi(a)$. By convexity of balls in $C_b(X)$, both $\gamma_n(t)$ and $\gamma_{n+1}(t)$ lie in that ball for every $t \in J$, so $\|\gamma_{n+1}(t) - \gamma_n(t)\|_\infty \le 2 \cdot 2^{-n} = 2^{1-n}$. Thus $(\gamma_n)$ is uniformly Cauchy in the Banach space $C_b(X)$ and converges uniformly to a continuous path $\gamma : I \to C_b(X)$ from $\Phi(x)$ to $\Phi(y)$. For every $t \in I$ and every $n$, $\gamma_n(t)$ lies within $2^{-n}$ of a vertex in $\Phi(V)$, so $\gamma(t) \in \overline{\Phi(V)} \subseteq \overline{\Phi(X)} = \Phi(X)$. Composing with $\Phi^{-1}$ yields a continuous path in $\overline{V}$ from $x$ to $y$.

*Local path connectedness.* Let $x \in X$ and let $O$ be a neighbourhood of $x$. Because $X$ is metrizable (hence regular) and locally connected, there is a connected open neighbourhood $V$ of $x$ with $\overline{V} \subseteq O$. By the preceding step, every point of $V$ is joined to $x$ by a path in $\overline{V} \subseteq O$, so the path component $P$ of $x$ in $O$ contains $V$ and is therefore a path-connected neighbourhood of $x$ contained in $O$. Hence $X$ is locally path connected. $\blacksquare$
