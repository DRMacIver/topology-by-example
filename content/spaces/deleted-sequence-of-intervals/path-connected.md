---
value: false
status: lean
lean: TopologyByExample.DeletedSequenceOfIntervals.not_pathPreconnectedSpace
---
We show that no path joins $0$ to $1$. Let $\gamma : [0, 1] \to \mathbb{R}$ be continuous for the
deleted sequence of intervals topology, with $\gamma(0) = 0$. The topology is finer than the
Euclidean one, so $\gamma$ is also continuous for the Euclidean topology. Let
$S = \{t \in [0, 1] : \gamma(t) \le 0\}$; it contains $0$, and it is closed, as the preimage of a
Euclidean closed set. We show that $S$ is open in $[0, 1]$. Then $S = [0, 1]$, as $[0, 1]$ is
connected, and $\gamma(1) \le 0$, so $\gamma(1) \ne 1$.

Let $t \in S$. If $\gamma(t) < 0$, the set $\{s : \gamma(s) < 0\} \subseteq S$ is an open set
containing $t$. Otherwise $\gamma(t) = 0$. The set $\mathbb{R} \setminus A$ is an open set
containing $0$, so there is $\eta > 0$ such that $\gamma(s) \notin A$ for every
$s \in [0, 1]$ with $|s - t| < \eta$. Let $s$ be such a point, and let $J$ be the closed interval
between $t$ and $s$; all its points are within $\eta$ of $t$. Suppose that $\gamma(s) > 0$. The
image $\gamma(J)$ is connected in the Euclidean topology and contains $\gamma(t) = 0$ and
$\gamma(s)$, so it contains $[0, \gamma(s)]$. Choose $n \ge 1$ with $\frac{1}{2n} < \gamma(s)$.
Then $\frac{1}{2n} \in A$ and $\frac{1}{2n} = \gamma(u)$ for some $u \in J$, a contradiction. So
$\gamma(s) \le 0$, and $S$ contains every point of $[0, 1]$ within $\eta$ of $t$. $\blacksquare$
