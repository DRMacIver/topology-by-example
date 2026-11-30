---
value: true
status: lean
lean: TopologyByExample.GolombSpace.instSemiregularSpace
---
Regular open sets are open, so it suffices to show that every open set $U$ contains a regular
open set containing any given point $x \in U$. Choose a basic progression $U_a(x) \subseteq U$
with $a \ge 1$ and $\gcd(a, x) = 1$. If $a \not\equiv 2 \pmod 4$, then $U_a(x)$ is regular open,
since [the basic progressions whose modulus is not $2$ modulo $4$ are regular open](results/regular-open-progressions.md).
If $a \equiv 2 \pmod 4$, then $a$ is even, so $x$ is odd and $\gcd(2a, x) = 1$; the modulus $2a$
is divisible by $4$, so $U_{2a}(x)$ is regular open by the same result, and
$x \in U_{2a}(x) \subseteq U_a(x) \subseteq U$. So the regular open sets form a base, and $X$ is
[semiregular](../../properties/semiregular.md). $\blacksquare$
