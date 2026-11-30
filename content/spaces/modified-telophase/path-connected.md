---
value: false
status: lean
lean: TopologyByExample.ModifiedTelophase.not_pathPreconnectedSpace
---
We show that there is no path $\gamma : [0, 1] \to X$ from $\infty_E$ to $0$. Suppose there is one,
and let $\pi : X \to [0, \infty]$ send $x \in [0, \infty)$ to $x$ and both points at infinity to
$\infty$. It is continuous: the preimage of a set $[0, b)$ is $[0, b)$, open in $X$, and the preimage of a
set $(a, \infty]$ is $(a, \infty) \cup \{\infty_E, \infty_D\}$, which is open since it contains
$U_E(a)$ and $U_D(a)$.

The set $T = \{t : \pi(\gamma(t)) = \infty\}$ is closed and contains $0$, so it has a greatest
element $s$, and $s < 1$ since $\gamma(1) = 0$. The point $\gamma(s)$ is a point at infinity; say it
is $\infty_P$, where $P$ is $E$ or $D$. The set $\gamma^{-1}(U_P(0))$ is a neighbourhood of $s$, so it
contains an interval $[s, u)$ with $s < u$. Choose $t_1$ with $s < t_1 < u$. Then
$v = \pi(\gamma(t_1))$ is finite, as $t_1 \notin T$.

The image of $[s, t_1]$ under $\pi \circ \gamma$ is a connected subset of $[0, \infty]$ containing $v$
and $\infty$, so it contains $[v, \infty]$, and in particular a natural number $n \ge v$ in $P$. So
$\pi(\gamma(t)) = n$ for some $t \in [s, t_1]$, and then $\gamma(t) = n$. But
$t \in [s, u)$, so $\gamma(t) \in U_P(0)$, which contains no point of $P$, a contradiction.
$\blacksquare$
