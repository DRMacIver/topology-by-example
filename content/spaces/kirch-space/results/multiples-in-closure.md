---
name: The closure of a progression contains the multiples of its modulus
status: lean
lean: TopologyByExample.KirchSpace.mem_closure_prog_of_dvd
order: 1
---
## Statement

Let $a$ and $b$ be positive integers. Every multiple of $a$ in $X$ lies in the closure of
$U_a(b)$.

## Proof

Let $x \in X$ be a multiple of $a$, and let $U_c(x)$ be a basic progression containing $x$, so
$c$ is squarefree and $\gcd(c, x) = 1$. Since $a$ divides $x$, also $\gcd(c, a) = 1$. By the
Chinese remainder theorem there is an integer $z$ with $z \equiv x \pmod c$ and
$z \equiv b \pmod a$; adding a multiple of $ac$ we may take $z \ge 1$. Then
$z \in U_c(x) \cap U_a(b)$. So every basic neighbourhood of $x$ meets $U_a(b)$, and
$x \in \overline{U_a(b)}$. $\blacksquare$
