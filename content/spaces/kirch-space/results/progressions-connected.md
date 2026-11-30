---
name: Every progression with a squarefree modulus is connected
status: lean
lean: TopologyByExample.KirchSpace.isPreconnected_prog
order: 3
---
## Statement

Let $a$ be a squarefree positive integer and $b$ a positive integer. Then $U_a(b)$ is not the
union of two disjoint nonempty sets open in $U_a(b)$. In particular every basic progression is
connected.

## Proof

Write $P = U_a(b)$. Suppose that $P$ is the union of two disjoint nonempty sets open in $P$.
They have the form $P \cap u$ and $P \cap v$ with $u$ and $v$ open in $X$; pick $t \in P \cap u$
and $s \in P \cap v$. We show that $P \cap u \cap v$ is nonempty, which contradicts the
disjointness.

Choose basic progressions $U_m(t) \subseteq u$ and $U_n(s) \subseteq v$, with $m$ and $n$
squarefree. Let $c = m / \gcd(m, a)$ and $d = n / \gcd(n, a)$. Then $c$ is coprime to $a$: a
prime dividing $c$ and $a$ would divide $\gcd(m, a)$ as well, and its square would divide
$\gcd(m, a) \cdot c = m$. Likewise $d$ is coprime to $a$. So $\gcd(cd, a) = 1$, and by the
Chinese remainder theorem there is $r \ge 1$ with $r \equiv 0 \pmod{cd}$ and
$r \equiv b \pmod a$. Then $r \in P$, so $r \in u$ or $r \in v$.

*Case $r \in u$.* Choose a basic progression $U_k(r) \subseteq u$, with $k$ squarefree and
$\gcd(k, r) = 1$. The least common multiple of $a$ and $n$ is $a d$. Since $d$ divides $r$, it
is coprime to $k$, so $\gcd(ad, k) = \gcd(a, k)$, a divisor of $a$. Now $s \equiv b \equiv r \pmod a$,
so $s \equiv r \pmod{\gcd(ad, k)}$, and by the Chinese remainder theorem (for moduli that need not
be coprime) there is $z \ge 1$ with $z \equiv s \pmod{ad}$ and $z \equiv r \pmod k$. Then
$z \equiv s \pmod a$ and $z \equiv s \pmod n$, as $a$ and $n$ divide $ad$; so $z \in P$,
$z \in U_n(s) \subseteq v$, and $z \in U_k(r) \subseteq u$.

*Case $r \in v$.* The same argument with the roles of $u$ and $v$, of $s$ and $t$, of $n$ and
$m$, and of $d$ and $c$ exchanged gives a point of $P \cap u \cap v$; it uses that $c$ divides
$r$. $\blacksquare$

The squarefreeness of the moduli $m$ and $n$ of the basic progressions inside $u$ and $v$ is used
only to make $c$ and $d$ coprime to $a$. In the
[Golomb space](../../golomb-space/index.md), whose topology also has the progressions with
non-squarefree moduli as open sets, the corresponding statement fails: there the progression
$U_2(1)$ of odd numbers is the union of the two disjoint open progressions $U_4(1)$ and $U_4(3)$.
