---
name: Basic progressions whose modulus is not $2$ modulo $4$ are regular open
status: lean
lean: TopologyByExample.GolombSpace.isRegularOpen_prog
order: 3
---
## Statement

Let $a$ and $b$ be positive integers with $\gcd(a, b) = 1$ and $a \not\equiv 2 \pmod 4$. Then
$U_a(b)$ is regular open: it is the interior of its closure.

## Proof

Since $U_a(b)$ is open, it lies in the interior of its closure. Conversely, let $x$ be in the
interior of $\overline{U_a(b)}$, and choose a basic progression $U_c(x) \subseteq \overline{U_a(b)}$
with $c \ge 1$ and $\gcd(c, x) = 1$. We show that $\gcd(a, x) = 1$ and then that
$x \in U_a(b)$.

*$\gcd(a, x) = 1$.* Suppose that a prime $p$ divides both $a$ and $x$. Let $q = p$ if $p$ is odd,
and $q = 4$ if $p = 2$; in the second case $4$ divides $a$, since $a$ is even and
$a \not\equiv 2 \pmod 4$. So $q \ge 3$ and $q$ divides $a$. Since $p$ divides $x$ and
$\gcd(c, x) = 1$, $p$ does not divide $c$, so $\gcd(c, q) = 1$. The numbers $1$ and $q - 1$ are
coprime to $q$ and are not congruent modulo $q$, since $q \ge 3$; let $r$ be one of them with
$r \not\equiv b \pmod q$. By the Chinese remainder theorem there is $z \ge 1$ with
$z \equiv x \pmod c$ and $z \equiv r \pmod q$. Then $z \in U_c(x) \subseteq \overline{U_a(b)}$,
and $\gcd(q, z) = \gcd(q, r) = 1$, so $U_q(z)$ is a neighbourhood of $z$ and meets $U_a(b)$ in a
point $w$. Since $q$ divides $a$, we get $r \equiv z \equiv w \equiv b \pmod q$, contrary to the
choice of $r$.

*$x \in U_a(b)$.* Since $\gcd(a, x) = 1$, the progression $U_a(x)$ is a neighbourhood of
$x \in \overline{U_a(b)}$, so it meets $U_a(b)$ in a point $w$, and
$x \equiv w \equiv b \pmod a$. $\blacksquare$

The condition on $a$ is needed: $U_2(1)$, the set of odd numbers, is not regular open, since its
closure is all of $X$ by [the result on multiples](multiples-in-closure.md) together with the fact
that every even number is a multiple of $2$.
