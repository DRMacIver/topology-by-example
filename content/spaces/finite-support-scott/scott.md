---
value: true
status: lean
lean: TopologyByExample.FiniteSupportScott.scott
---
Let $D$ be nonempty and directed in the
[specialisation order](results/order.md), with supremum $z$.
If $D$ contains a maximal point then that point is $z$. Otherwise
$D$ consists of finite sets and $t$ is an upper bound, so $z$ cannot
be any $q_a$. Every coordinate $a\in s(z)$ occurs in some member of
$D$, since otherwise $q_a$ would be an upper bound. Directedness
therefore puts every finite subset of $s(z)$ inside some member of
$D$. Thus any basic open set containing $z$ meets $D$, proving that
the basic opens are Scott-open.

Conversely, the directed family of all finite sets has supremum $t$.
Hence a Scott-open set containing $t$ contains a finite set $F$, and
by upward closure contains $U_F$. At all other points the principal
upper sets are open, so the Scott-open set is open everywhere. $\blacksquare$
