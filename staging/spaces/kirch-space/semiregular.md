---
value: false
status: lean
lean: TopologyByExample.KirchSpace.not_semiregularSpace
---
We show that no regular open set $V$ satisfies $1 \in V \subseteq U_2(1)$; since $U_2(1)$, the
set of odd numbers, is an open neighbourhood of $1$, the regular open sets then do not form a
base, and $X$ is not [semiregular](../../properties/semiregular.md).

Suppose that $V$ is such a set. Being open, $V$ contains a basic progression $U_s(1)$ with $s$
squarefree. Let $t$ be $s$ divided by $\gcd(s, 2)$; then $t$ is odd and squarefree, and $s$
divides $2t$, so $U_{2t}(1) \subseteq U_s(1) \subseteq V$.

*Every point $y$ of $U_t(1)$ lies in the closure of $U_{2t}(1)$.* Let $U_k(y)$ be a basic
neighbourhood of $y$, with $\gcd(k, y) = 1$. We show that $y \equiv 1 \pmod{\gcd(k, 2t)}$; then by
the Chinese remainder theorem (for moduli that need not be coprime) there is $z \ge 1$ with
$z \equiv y \pmod k$ and $z \equiv 1 \pmod{2t}$, a point of $U_k(y) \cap U_{2t}(1)$. If $y$ is
odd, then $y \equiv 1 \pmod 2$ and $y \equiv 1 \pmod t$, so $y \equiv 1 \pmod{2t}$, as $t$ is
odd. If $y$ is even, then $k$ is odd, so $\gcd(k, 2t) = \gcd(k, t)$ divides $t$, and
$y \equiv 1 \pmod t$.

So the open set $U_t(1)$ lies in $\overline{U_{2t}(1)} \subseteq \overline{V}$, hence in the
interior of $\overline{V}$, which is $V$ since $V$ is regular open. But $U_t(1)$ contains the even
number $1 + t$, while $V$ consists of odd numbers. This contradiction proves the claim.
$\blacksquare$
