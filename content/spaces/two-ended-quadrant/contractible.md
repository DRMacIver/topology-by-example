---
value: true
status: lean
lean: TopologyByExample.TwoEndedQuadrant.contractibleSpace
---
We construct a homotopy $H_1 : I \times Q \to Q$ from the identity to a map taking values in the
Euclidean quadrant $A$, and compose it with the straight-line contraction of $A$ to $(0, 0)$.

For $s \ge 1$ and $p = (x, y) \in A$, set $m = \max(x, y)$, $d = \max(m, s)$, and
$\lambda = (s / d)^2 \in (0, 1]$, and define
$$\psi_s(p) = ((1 - \lambda) s + \lambda x,\; (1 - \lambda) s + \lambda y) \in A.$$
When $m \le s$, we have $d = s$, $\lambda = 1$, and $\psi_s(p) = p$. For all $p \in A$,
each coordinate satisfies $\psi_s(p)_i - s = \lambda (p_i - s)$.

Define $H_1(0, z) = z$, and for $t \in (0, 1]$ with $s = 1 / t \ge 1$, set
$H_1(t, p) = \psi_s(p)$ for $p \in A$ and $H_1(t, c) = H_1(t, r) = (s, s)$.

*Continuity at $(t, p)$ with $t > 0$ and $p \in A$.* On $(0, 1] \times A$, $H_1$ is built from
continuous real operations with denominator $d \ge s > 0$.

*Continuity at $(0, p)$ with $p \in A$.* Set $B = \max(x, y) + 1$. On the open neighbourhood
$\{t \in I : t < 1/B\} \times \{q \in A : \max(q_1, q_2) < B\}$, we have $1/t > B > \max(q_1, q_2)$
whenever $t > 0$, so $H_1(t, q) = q$. Thus $H_1$ agrees with the projection onto $Q$ on an open
neighbourhood of $(0, p)$.

*Continuity at $(t_0, c)$ with $t_0 > 0$.* Set $s_0 = 1 / t_0$ and $S = s_0 + 1$. Given
$\varepsilon > 0$, choose a neighbourhood of $t_0$ in $(0, 1]$ on which $|1/t - s_0| < \varepsilon/2$
and $1/t \le S$, and let $M = \max(S, 4 S^2 / \varepsilon)$. For $t$ in this neighbourhood and
$q \in U_M \cap A$, we have $m = \max(q_1, q_2) \ge q_1 > M \ge S \ge s$, so
$|\psi_s(q)_i - s| = (s/m)^2 |q_i - s| \le (S/m)^2 (2m) = 2 S^2 / m < \varepsilon / 2$, and hence
$|\psi_s(q)_i - s_0| < \varepsilon$. The same holds at $(t, c)$ directly.

*Continuity at $(0, c)$.* Given $U_N$, take $\{t \in I : t < 1/(N+1)\} \times U_N$. For $t > 0$ in
this set we have $s = 1/t > N + 1 > N$, so $(s, s) \in U_N$, and for $q \in U_N \cap A$ the convex
combination $(1 - \lambda) s + \lambda q_1$ exceeds $N$, giving $\psi_s(q) \in U_N$.

*Continuity at $(t, r)$.* Exchanging the two coordinates and the two ends $c$ and $r$ is a
homeomorphism of $Q$ commuting with $H_1$, which gives continuity at $(t, r)$ from the cases for
$(t, c)$.

Finally, $H_1(1, \cdot)$ maps $Q$ continuously into the open Euclidean subspace $A$, so
$H_2(t, z) = (1 - t) H_1(1, z)$ is a continuous homotopy from $H_1(1, \cdot)$ to the constant map
at $(0, 0)$. Concatenating $H_1$ and $H_2$ shows that $Q$ is
[contractible](../../properties/contractible.md). $\blacksquare$
