---
name: The pseudo-arc is not pseudo-contractible
status: lean
lean: TopologyByExample.PseudoArcConstruction.not_pseudoContractible
---
## Statement

A space $X$ is *pseudo-contractible* if there are a continuum $C$, points $a, b \in C$ and a
continuous map $F : X \times C \to X$ such that $F(\cdot, a)$ is the identity and $F(\cdot, b)$ is
constant.

There are no compact connected space $C$, points $a, b \in C$, point $x_0 \in P$ and
continuous map $F : P \times C \to P$ with $F(x, a) = x$ and $F(x, b) = x_0$ for every
$x \in P$. In particular $P$ is not pseudo-contractible.

## Proof

Work with the pseudo-arc $P$ constructed in the plane with the maximum metric $d$, and let
$p = (0, 0)$ and $q = (1, 0)$, so $d(p, q) = 1$. The chains of the construction cover $P$, have
arbitrarily small mesh, and have $p$ in their first link and $q$ in their last. Mapping the
links of such a chain in order onto consecutive subintervals of $[0, 1]$ (by a partition of
unity subordinate to the chain) gives, for each $\varepsilon > 0$, a continuous surjection
$f : P \to [0, 1]$ with $f(p) = 0$ and $f(q) = 1$ whose fibres have diameter less than
$\varepsilon$.

Suppose $C$, $a$, $b$, $x_0$ and $F$ are as in the statement. We derive a contradiction.

*Step 1: scales.* By compactness of $P \times P \times C$ there is $\delta > 0$ such that
$d(x, y) < \delta$ implies $d(F(x, t), F(y, t)) < 1/2$ for every $t \in C$. Take $f$ as above with
$\varepsilon = \min\{\delta, 1/4\}$ and write $u = f$. By compactness of
$\{(x, y) : d(x, y) \ge \varepsilon\}$, on which $|u(x) - u(y)| > 0$, there is $\alpha$ with
$0 < \alpha < 1/2$ such that $|u(x) - u(y)| \le 4\alpha$ implies $d(x, y) < \varepsilon$. In
particular, if $u(x) = 1 - \alpha$ and $u(y) = \alpha$ then $d(x, q) < 1/4$ and $d(y, p) < 1/4$, so
$d(x, y) \ge 1/2$.

*Step 2: folding $u$.* Let $L = \{u \le 1 - \alpha\}$ and $R = \{u \ge \alpha\}$, and let $K_p$
be the component of $p$ in $L$ and $K_q$ the component of $q$ in $R$. These are subcontinua of
$P$. If they met, then, $P$ being hereditarily indecomposable, one would contain the other; but
$q \notin L$ and $p \notin R$. So they are disjoint. In the compact space $L$ the component $K_p$
is the intersection of the sets clopen in $L$ containing $p$, so some set $A$ clopen in $L$
contains $p$ and misses $K_q$. Likewise some set $B$ clopen in $R$ contains $q$ and misses $A$.
The sets $A$ and $B$ are closed in $P$, and the frontier of $A$ lies in $\{u = 1 - \alpha\}$ and
that of $B$ in $\{u = \alpha\}$. Define
$$
v = u \text{ on } A, \qquad v = 2 - 4\alpha + u \text{ on } B, \qquad
v = 2 - 2\alpha - u \text{ elsewhere}.
$$
The formulas agree on the frontiers of $A$ and $B$, so $v$ is continuous, with $v(p) = 0$ and
$v(q) = 3 - 4\alpha$. At every point one of three cases holds: $v = u$ and $u \le 1 - \alpha$;
or $v = 2 - 2\alpha - u$; or $v = 2 - 4\alpha + u$ and $u \ge \alpha$. A check of these cases
gives two facts.

1. If $v(x) = 1 - \alpha$ then $u(x) = 1 - \alpha$, and if $v(y) = 2 - 3\alpha$ then
   $u(y) = \alpha$.
2. If $|v(x) - (1 - \alpha)| + |v(y) - (2 - 3\alpha)| = 1 - 2\alpha$, then $|u(x) - u(y)| \le 4\alpha$.
   Indeed, if $s = |v(x) - (1 - \alpha)|$, then $u(x)$ is within $2\alpha$ of
   $1 - \alpha - s$, and $u(y)$ is within $2\alpha$ of $\alpha + (1 - 2\alpha - s)$, which is
   the same number.

*Step 3: a field on the diamond.* For $x = (x_1, x_2) \in P^2$ and $t \in C$ put
$$
E(x, t) = \bigl(v(F(x_1, t)) - (1 - \alpha),\ v(F(x_2, t)) - (2 - 3\alpha)\bigr) \in \mathbb{R}^2,
$$
let $V = E(\cdot, a)$, so $V(x) = (v(x_1) - (1 - \alpha), v(x_2) - (2 - 3\alpha))$, and let
$S = \{x : |V_1(x)| + |V_2(x)| = 1 - 2\alpha\}$, a closed subset of $P^2$. We show that
$E(x, t) \neq 0$ for $x \in S$ and $t \in C$. If $E(x, t) = 0$, then by fact 1,
$u(F(x_1, t)) = 1 - \alpha$ and $u(F(x_2, t)) = \alpha$, so $d(F(x_1, t), F(x_2, t)) \ge 1/2$ by
Step 1. But $x \in S$ gives $|u(x_1) - u(x_2)| \le 4\alpha$ by fact 2, so $d(x_1, x_2) < \delta$
and $d(F(x_1, t), F(x_2, t)) < 1/2$.

*Step 4: moving along $C$.* Say that $t \in C$ is *good* if $E(\cdot, t)$, restricted to $S$,
agrees there with a continuous nowhere-zero map $P^2 \to \mathbb{R}^2$. By compactness,
$\|E\| \ge m$ on $S \times C$ for some $m > 0$, and for all $t'$ near $t$ the maps
$E(\cdot, t')$ and $E(\cdot, t)$ differ by less than $m$ everywhere on $P^2$. For such $t'$, if $W$
is a nowhere-zero extension of $E(\cdot, t)|_S$, then
$\max\{1, m / \|W\|\} W - E(\cdot, t) + E(\cdot, t')$ is a nowhere-zero extension of
$E(\cdot, t')|_S$ (its first term has norm at least $m$, and equals $W$ on $S$), and
symmetrically. So the good parameters form a clopen set. The parameter $b$
is good: $E(x, b) = (v(x_0) - (1 - \alpha), v(x_0) - (2 - 3\alpha))$ is constant, and nonzero
because $1 - \alpha \ne 2 - 3\alpha$. As $C$ is connected, $a$ is good: some continuous
nowhere-zero $W : P^2 \to \mathbb{R}^2$ agrees with $V$ on $S$.

*Step 5: a field pointing outwards.* Let $\rho = |V_1| + |V_2|$ and define $G = W$ where
$\rho \le 1 - 2\alpha$ and $G = V$ where $\rho \ge 1 - 2\alpha$. This is continuous, and nowhere
zero, since $V(x) = 0$ forces $\rho(x) = 0$. If $x_i = p$ then $V_i(x)$ is $-(1 - \alpha)$ or
$-(2 - 3\alpha)$, of absolute value more than $1 - 2\alpha$, so $G_i(x) = V_i(x) < 0$. If $x_i = q$
then $V_i(x)$ is $2 - 3\alpha$ or $1 - \alpha$, again more than $1 - 2\alpha$, so
$G_i(x) = V_i(x) > 0$.

*Step 6: no such field.* Let $\|G\| \ge m > 0$ in the maximum norm, and by uniform continuity
choose $\eta > 0$ such that points of $P^2$ whose coordinates are within $\eta$ have values of $G$
within $m$. Take $f$ as above with $\varepsilon = \eta$ and let $\pi = f \times f : P^2 \to [0, 1]^2$,
a closed continuous surjection. For $i = 1, 2$ let $A_i = \pi\{G_i \ge 0\}$ and
$B_i = \pi\{G_i \le 0\}$. These are closed, $A_i \cup B_i = [0, 1]^2$, $A_i$ contains the face
$\{s_i = 1\}$ and $B_i$ the face $\{s_i = 0\}$ (a point with $s_i = 1$ is the image of a point
with $x_i = q$, where $G_i > 0$). The map
$$
s \mapsto \Bigl(\operatorname{clamp}_{[0,1]}\bigl(s_i + \operatorname{dist}(s, A_i) - \operatorname{dist}(s, B_i)\bigr)\Bigr)_{i = 1, 2}
$$
has a fixed point $s$ by the Brouwer fixed point theorem, and then $s \in A_i \cap B_i$ for each
$i$: if $s \notin A_i$ then $s_i < 1$ and $s$ would move up in coordinate $i$, and if
$s \notin B_i$ it would move down. Choose $x$ with $\pi(x) = s$, and for each $i$ points $y, z$
with $\pi(y) = \pi(z) = s$, $G_i(y) \ge 0$ and $G_i(z) \le 0$. The coordinates of $x$ and of $y$
lie in common fibres of $f$, so are within $\eta$, and similarly for $z$. Hence
$-m < G_i(x) < m$ for each $i$, contradicting $\|G(x)\| \ge m$. $\blacksquare$
