---
value: true
status: lean
lean: TopologyByExample.PseudoArcConstruction.countablePower_fixedPointProperty
---

Let $P$ be the [pseudo-arc](../pseudo-arc/index.md), let
$f : P^{\mathbb N} \to P^{\mathbb N}$ be continuous, and fix a metric $d$ on $P$.
Since $P^{\mathbb N}$ is compact, it suffices to find, for every
$\varepsilon > 0$, a point $x$ with $d(x_i, f(x)_i) < \varepsilon$ for all $i$.
The pseudo-arc is arc-like: there is a
[continuous surjection $\varphi : P \to [0, 1]$ whose fibres have diameter less than $\varepsilon$](../pseudo-arc/results/arc-like.md).
So it is enough to find $x$ with $\varphi(x_i) = \varphi(f(x)_i)$ for all $i$.

Embed $P$ in the Hilbert cube $Q$. By the Tietze theorem, extend $\varphi$ to a
map $G : Q \to [0, 1]$, and extend the map
$P^{\mathbb N} \to [0, 1]^{\mathbb N}$, $x \mapsto (\varphi(f(x)_i))_i$, to a map
$H : Q^{\mathbb N} \to [0, 1]^{\mathbb N}$. By compactness it suffices to find,
for every open neighbourhood $V$ of $P$ in $Q$, a point $y \in V^{\mathbb N}$
with $G(y_i) = H(y)_i$ for all $i$.

Since $Q$ is locally path connected and $P$ is connected, there is a path
$\gamma$ in $V$ from a point of $\varphi^{-1}(0)$ to a point of
$\varphi^{-1}(1)$. Compare the two maps of $[0, 1]^{\mathbb N}$ into itself
given by $t \mapsto (G(\gamma(t_i)))_i$ and
$t \mapsto H((\gamma(t_i))_i)$. The $i$-th coordinate of the first is $0$ on the
face $t_i = 0$ and $1$ on the face $t_i = 1$, while every coordinate of the
second lies in $[0, 1]$. So the $i$-th coordinate of their difference is at most
$0$ on the face $t_i = 0$ and at least $0$ on the face $t_i = 1$. For each $n$,
the Poincaré–Miranda theorem, applied to the first $n$ coordinates on the copy
of $[0, 1]^n$ consisting of the $t$ with $t_i = 0$ for all $i \ge n$, gives a point at which
the first $n$ coordinates of the two maps agree; a limit point of these points,
which exists by compactness, is a $t$ at which the two maps agree. The point $y = (\gamma(t_i))_i$ is as required. $\blacksquare$
